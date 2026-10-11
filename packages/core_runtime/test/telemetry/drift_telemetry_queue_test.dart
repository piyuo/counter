import 'dart:async';
import 'dart:io';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/database/app_database.dart';
import 'package:core_runtime/database/telemetry_queue.dart' show kTelemetryQueueSchemaVersion;
import 'package:core_runtime/telemetry/drift_telemetry_queue.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

final _timesByKey = <String, int>{};
var _nextTimeIndex = 0;

int _timeFor(String key) => _timesByKey.putIfAbsent(key, () {
  final minuteOfDay = _nextTimeIndex++ * 5;
  return minuteOfDay ~/ 60 * 100 + minuteOfDay % 60;
});

core_domain.Observation _observation(
  String id, {
  core_domain.Target target = core_domain.Target.people,
  core_domain.ObservationGranularity granularity = core_domain.ObservationGranularity.minutes5,
}) {
  final time = _timeFor(id);
  return core_domain.Observation(
    target: target,
    granularity: granularity,
    year: 2026,
    month: 1,
    day: 1,
    hour: time ~/ 100,
    minute: time % 100,
    frameCount: 0,
    coveredSeconds: 0,
    areas: const [],
  );
}

int _id(String key, {core_domain.Target target = core_domain.Target.people}) => _observation(key, target: target).id;

void main() {
  late AppDatabaseFun db;
  late DriftTelemetryQueue repo;
  late Directory tempDir;
  late String dbPath;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('drift_telemetry_queue_test_');
    dbPath = '${tempDir.path}${Platform.pathSeparator}telemetry_test.db';
    db = await AppDatabase.open(filePath: dbPath);
    repo = DriftTelemetryQueue(db);
  });

  tearDown(() async {
    await db()!.close();
    await AppDatabase.removeFile(filePath: dbPath);
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('DriftTelemetryQueue', () {
    test('enqueue inserts a row retrievable by fetchReady', () async {
      await repo.add(_observation('p1'));
      final rows = await repo.fetchReady();
      expect(rows.length, 1);
      expect(rows.first.observation.id, _id('p1'));
    });

    test('enqueue round-trips the payload JSON correctly', () async {
      final original = _observation('p1', target: core_domain.Target.vehicle).copyWith(
        frameCount: 8,
        coveredSeconds: 15,
        confidenceSum: 3.75,
        confidenceSampleCount: 4,
        weekendOverride: false,
        areas: const [core_domain.AreaActivity(areaId: 0, areaName: 'Global', passBy: 2)],
      );
      await repo.add(original);
      final row = (await repo.fetchReady()).single;
      expect(row.observation, original);
      expect(row.createdAtUtc.isUtc, isTrue);
      expect(row.uploadedAtUtc, isNull);
    });

    test('enqueue keeps same-slot observations for each target', () async {
      final people = _observation('same-slot', target: core_domain.Target.people);
      final vehicles = _observation('same-slot', target: core_domain.Target.vehicle);

      await repo.add(people);
      await repo.add(vehicles);

      final rows = await repo.fetchReady();
      expect(rows, hasLength(2));
      expect(rows.map((row) => row.observation.target).toSet(), {
        core_domain.Target.people,
        core_domain.Target.vehicle,
      });
      expect(rows.map((row) => row.observation.id).toSet(), {people.id, vehicles.id});
    });

    test('enqueue rejects observations that are not five-minute slots', () async {
      await expectLater(
        repo.add(_observation('hourly', granularity: core_domain.ObservationGranularity.hour)),
        throwsArgumentError,
      );

      expect(await repo.pendingCount(), 0);
    });

    test('enqueue ignores duplicate payload IDs and preserves the first row', () async {
      final original = _observation('dup-1');
      final duplicate = original.copyWith(frameCount: 99);
      await repo.add(original);
      await repo.add(duplicate);

      expect(await repo.pendingCount(), 1);
      final rows = await repo.fetchReady(limit: 10);
      expect(rows, hasLength(1));
      expect(rows.single.observation.id, _id('dup-1'));
      expect(rows.single.observation.frameCount, original.frameCount);
    });

    test('enqueue preserves the original payload and timestamps for a duplicate uploaded observation', () async {
      final original = _observation('uploaded');
      await repo.add(original);
      await repo.markUploadedBatch([original.id]);
      final before = (await repo.fetchRecent()).single;
      expect(before.uploadedAtUtc?.isUtc, isTrue);

      await repo.add(original.copyWith(frameCount: 99));

      final after = (await repo.fetchRecent()).single;
      expect(after.observation, original);
      expect(after.createdAtUtc, before.createdAtUtc);
      expect(after.uploadedAtUtc, before.uploadedAtUtc);
      expect(await repo.fetchReady(), isEmpty);
    });

    test('fetchReady rejects a stored observation with an unsupported schema version', () async {
      final observation = _observation('unsupported');
      await repo.add(observation);
      final database = db()!;
      final version = kTelemetryQueueSchemaVersion + 1;
      await (database.update(
        database.telemetryQueue,
      )..where((t) => t.id.equals(observation.id))).write(TelemetryQueueCompanion(schemaVersion: Value(version)));

      await expectLater(
        repo.fetchReady(),
        throwsA(isA<FormatException>().having((error) => error.message, 'message', contains('$version'))),
      );
    });

    test('fetchReady excludes rows that are delivered', () async {
      await repo.add(_observation('pending'));
      await repo.add(_observation('delivered'));
      await repo.markUploadedBatch([_id('delivered')]);

      final rows = await repo.fetchReady();
      expect(rows.any((r) => r.observation.id == _id('pending')), isTrue);
      expect(rows.any((r) => r.observation.id == _id('delivered')), isFalse);
    });

    test('fetchReady returns at most [limit] items', () async {
      for (var i = 0; i < 5; i++) {
        await repo.add(_observation('p$i'));
      }
      final rows = await repo.fetchReady(limit: 3);
      expect(rows.length, 3);
    });

    test('fetchReady sorts oldest first and fetchRecent sorts newest first by enqueue time', () async {
      final newer = _observation('newer');
      final older = _observation('older');
      await repo.add(newer);
      await repo.add(older);
      final database = db()!;
      final yesterday = DateTime.now().toUtc().subtract(const Duration(days: 1));
      await (database.update(database.telemetryQueue)..where((t) => t.id.equals(older.id))).write(
        TelemetryQueueCompanion(createdAtMs: Value(yesterday.millisecondsSinceEpoch)),
      );

      expect((await repo.fetchReady()).map((row) => row.observation), [older, newer]);
      expect((await repo.fetchRecent()).map((row) => row.observation), [newer, older]);
    });

    test('TelemetryQueue helper predicates match delivered state', () async {
      await repo.add(_observation('pending'));
      await repo.add(_observation('delivered'));
      await repo.add(_observation('recent-delivered'));
      await repo.markUploadedBatch([_id('delivered'), _id('recent-delivered')]);

      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('pending')))).write(
        TelemetryQueueCompanion(
          createdAtMs: Value(DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch),
        ),
      );

      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('delivered')))).write(
        TelemetryQueueCompanion(
          uploadedAtMs: Value(DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch),
        ),
      );

      final tenDaysAgoMs = DateTime.now().toUtc().subtract(const Duration(days: 10)).millisecondsSinceEpoch;
      final beforeMs = DateTime.now().toUtc().subtract(const Duration(days: 10)).millisecondsSinceEpoch;

      final pendingRows =
          await (db()!.select(db()!.telemetryQueue)
                ..where((t) => t.isPending)
                ..orderBy([(t) => OrderingTerm.asc(t.createdAtMs)]))
              .get();
      final deliveredRows =
          await (db()!.select(db()!.telemetryQueue)
                ..where((t) => t.isUploaded)
                ..orderBy([(t) => OrderingTerm.asc(t.createdAtMs)]))
              .get();
      final createdBeforeRows = await (db()!.select(
        db()!.telemetryQueue,
      )..where((t) => t.isCreatedBefore(beforeMs))).get();
      final deliveredAfterRows = await (db()!.select(
        db()!.telemetryQueue,
      )..where((t) => t.isUploadedAfter(tenDaysAgoMs))).get();

      expect(pendingRows.map((row) => row.id), contains(_id('pending')));
      expect(pendingRows.map((row) => row.id), isNot(contains(_id('delivered'))));
      expect(pendingRows.map((row) => row.id), isNot(contains(_id('recent-delivered'))));
      expect(deliveredRows.map((row) => row.id), contains(_id('delivered')));
      expect(deliveredRows.map((row) => row.id), contains(_id('recent-delivered')));
      expect(deliveredRows.map((row) => row.id), isNot(contains(_id('pending'))));
      expect(createdBeforeRows.map((row) => row.id), contains(_id('pending')));
      expect(createdBeforeRows.map((row) => row.id), isNot(contains(_id('recent-delivered'))));
      expect(deliveredAfterRows.map((row) => row.id), contains(_id('recent-delivered')));
      expect(deliveredAfterRows.map((row) => row.id), isNot(contains(_id('pending'))));
    });

    test('markUploadedBatch handles empty list gracefully', () async {
      await repo.markUploadedBatch([]);
      expect(await repo.pendingCount(), 0);
    });

    test('markUploadedBatch excludes items from pending and batch marks delivered', () async {
      await repo.add(_observation('p1'));
      await repo.add(_observation('p2'));
      await repo.add(_observation('p3'));

      await repo.markUploadedBatch([_id('p1'), _id('p3')]);

      final ready = await repo.fetchReady(limit: 10);
      expect(ready.map((r) => r.observation.id), [_id('p2')]);
      expect(await repo.pendingCount(), 1);

      final available = await repo.fetchRecent(daysBack: 7);
      final p1 = available.firstWhere((row) => row.observation.id == _id('p1'));
      final p3 = available.firstWhere((row) => row.observation.id == _id('p3'));
      expect(p1.isUploaded, isTrue);
      expect(p3.isUploaded, isTrue);
    });

    test('markUploadedBatch on unknown ids is a no-op', () async {
      await repo.add(_observation('p1'));
      await repo.markUploadedBatch([-1, -2]);
      expect(await repo.pendingCount(), 1);
    });

    test('pruneExpired keeps the row at the cutoff and removes the row one millisecond earlier', () async {
      final old = _observation('old');
      final atCutoff = _observation('at-cutoff');
      await repo.add(old);
      await repo.add(atCutoff);
      final database = db()!;
      final cutoff = DateTime.now().toUtc().subtract(const Duration(days: 1));
      final cutoffMs = cutoff.millisecondsSinceEpoch;
      await (database.update(
        database.telemetryQueue,
      )..where((t) => t.id.equals(old.id))).write(TelemetryQueueCompanion(createdAtMs: Value(cutoffMs - 1)));
      await (database.update(
        database.telemetryQueue,
      )..where((t) => t.id.equals(atCutoff.id))).write(TelemetryQueueCompanion(createdAtMs: Value(cutoffMs)));

      await repo.pruneExpired(cutoff);

      expect((await repo.fetchReady()).map((row) => row.observation), [atCutoff]);
    });

    test('pruneExpired keeps items created after the cutoff', () async {
      await repo.add(_observation('p1'));
      await repo.pruneExpired(DateTime.utc(2000));
      expect(await repo.pendingCount(), 1);
    });

    test('pruneExpired removes rows older than cutoff regardless of delivery state', () async {
      await repo.add(_observation('old-pending'));
      await repo.add(_observation('old-delivered'));
      await repo.markUploadedBatch([_id('old-delivered')]);

      final oldCreatedMs = DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch;
      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('old-pending')))).write(
        TelemetryQueueCompanion(createdAtMs: Value(oldCreatedMs)),
      );
      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('old-delivered')))).write(
        TelemetryQueueCompanion(createdAtMs: Value(oldCreatedMs)),
      );

      await repo.pruneExpired(DateTime.now().toUtc().subtract(const Duration(days: 10)));

      final available = await repo.fetchRecent(daysBack: 30);
      expect(available.any((r) => r.observation.id == _id('old-delivered')), isFalse);
      expect(await repo.pendingCount(), 0);
    });

    test('pendingCount returns 0 for an empty queue', () async {
      expect(await repo.pendingCount(), 0);
    });

    test('pendingCount reflects the total number of rows', () async {
      await repo.add(_observation('p1'));
      await repo.add(_observation('p2'));
      expect(await repo.pendingCount(), 2);
      await repo.markUploadedBatch([_id('p1')]);
      expect(await repo.pendingCount(), 1);
    });

    test('fetchRecent returns rows created within daysBack', () async {
      await repo.add(_observation('delivered'));
      await repo.add(_observation('pending'));
      await repo.markUploadedBatch([_id('delivered')]);

      final rows = await repo.fetchRecent(daysBack: 7);
      expect(rows.map((row) => row.observation.id), containsAll(<int>[_id('delivered'), _id('pending')]));

      final delivered = rows.firstWhere((row) => row.observation.id == _id('delivered'));
      final pending = rows.firstWhere((row) => row.observation.id == _id('pending'));
      expect(delivered.isUploaded, isTrue);
      expect(delivered.uploadedAtUtc, isNotNull);
      expect(pending.isUploaded, isFalse);
      expect(pending.uploadedAtUtc, isNull);
    });

    test('fetchRecent excludes rows older than daysBack by createdAt', () async {
      await repo.add(_observation('old-pending'));
      await repo.add(_observation('old-delivered'));
      await repo.markUploadedBatch([_id('old-delivered')]);
      await repo.add(_observation('recent-pending'));

      final elevenDaysAgoMs = DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch;
      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('old-pending')))).write(
        TelemetryQueueCompanion(createdAtMs: Value(elevenDaysAgoMs)),
      );
      await (db()!.update(db()!.telemetryQueue)..where((t) => t.id.equals(_id('old-delivered')))).write(
        TelemetryQueueCompanion(createdAtMs: Value(elevenDaysAgoMs)),
      );

      final rows = await repo.fetchRecent(daysBack: 7);
      final ids = rows.map((row) => row.observation.id).toList();

      expect(ids, contains(_id('recent-pending')));
      expect(ids, isNot(contains(_id('old-pending'))));
      expect(ids, isNot(contains(_id('old-delivered'))));
    });

    test('appendUploadLog + fetchRecentUploadLogs stores and reads newest-first rows', () async {
      final now = DateTime.now().toUtc();
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(now.subtract(const Duration(minutes: 65)), success: true),
          attemptedAtUtc: now.subtract(const Duration(minutes: 65)),
          success: true,
          payloadSizeKb: 0,
        ),
      );
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(now, success: false),
          attemptedAtUtc: now,
          success: false,
          payloadSizeKb: 42,
          payloadCount: 8,
          error: 'transport_exception',
        ),
      );

      final logs = await repo.fetchRecentUploadLogs(daysBack: 7, limit: 10);
      expect(logs.length, 2);
      expect(logs.first.datetime.isAfter(logs.last.datetime), isTrue);
      expect(logs.first.id, greaterThan(logs.last.id));
      expect(logs.first.success, isFalse);
      expect(logs.first.error, 'transport_exception');
      expect(logs.first.payloadCount, 8);
      expect(logs.first.payloadSizeKb, 42);
      expect((await repo.fetchRecentUploadLogs(limit: 1)).single.id, logs.first.id);
    });

    test('watchLatestUploadLog emits existing history and newer attempts until pruned', () async {
      final successTime = DateTime.utc(2026, 5, 19, 15, 20);
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(successTime, success: true),
          attemptedAtUtc: successTime,
          success: true,
          payloadSizeKb: 2,
        ),
      );

      final latest = StreamIterator(repo.watchLatestUploadLog());
      addTearDown(latest.cancel);
      expect(await latest.moveNext(), isTrue);
      expect(latest.current?.success, isTrue);
      expect(latest.current?.datetime, successTime.toLocal());

      final failureTime = successTime.add(const Duration(minutes: 10));
      final next = latest.moveNext();
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(failureTime, success: false),
          attemptedAtUtc: failureTime,
          success: false,
          payloadSizeKb: 2,
        ),
      );
      expect(await next, isTrue);
      expect(latest.current?.success, isFalse);
      expect(latest.current?.datetime, failureTime.toLocal());

      final afterPrune = latest.moveNext();
      await repo.pruneUploadLogs(failureTime.add(const Duration(seconds: 1)));
      expect(await afterPrune, isTrue);
      expect(latest.current, isNull);
    });

    test('appendUploadLog reuses the same hour/status bucket on repeated failure retries', () async {
      final currentUtc = DateTime.now().toUtc();
      final attempt = DateTime.utc(currentUtc.year, currentUtc.month, currentUtc.day, currentUtc.hour, 1);

      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(attempt, success: false),
          attemptedAtUtc: attempt,
          success: false,
          payloadSizeKb: 10,
          retryCount: 0,
          error: 'transport_exception',
        ),
      );
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(attempt.add(const Duration(minutes: 1)), success: false),
          attemptedAtUtc: attempt.add(const Duration(minutes: 1)),
          success: false,
          payloadSizeKb: 12,
          retryCount: 1,
          error: 'transport_exception',
        ),
      );

      final logs = await repo.fetchRecentUploadLogs(daysBack: 7, limit: 10);

      expect(logs.length, 1);
      expect(logs.single.success, isFalse);
      expect(logs.single.error, 'transport_exception');
      expect(logs.single.datetime, attempt.add(const Duration(minutes: 1)).toLocal());
    });

    test('appendUploadLog keeps separate success and failure buckets in the same hour', () async {
      final currentUtc = DateTime.now().toUtc();
      final attempt = DateTime.utc(currentUtc.year, currentUtc.month, currentUtc.day, currentUtc.hour, 1);

      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(attempt, success: false),
          attemptedAtUtc: attempt,
          success: false,
          payloadSizeKb: 10,
          retryCount: 1,
          error: 'transport_exception',
        ),
      );
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(attempt.add(const Duration(minutes: 20)), success: true),
          attemptedAtUtc: attempt.add(const Duration(minutes: 20)),
          success: true,
          payloadSizeKb: 8,
          retryCount: 2,
        ),
      );

      final logs = await repo.fetchRecentUploadLogs(daysBack: 7, limit: 10);

      expect(logs.length, 2);
      expect(logs.where((log) => log.success).length, 1);
      expect(logs.where((log) => !log.success).length, 1);
    });

    test('fetchUploadLogById returns the matching upload log', () async {
      final attempt = DateTime.utc(2026, 5, 19, 12, 1);
      final log = core_domain.UploadLog(
        id: core_domain.UploadLog.generateIdFromUtcTime(attempt, success: false),
        attemptedAtUtc: attempt,
        success: false,
        payloadSizeKb: 12,
        payloadCount: 6,
        retryCount: 1,
        error: 'transport_exception',
      );
      await repo.appendUploadLog(log);

      final fetched = await repo.fetchUploadLogById(log.id);

      expect(fetched, isNotNull);
      expect(fetched!.id, log.id);
      expect(fetched.attemptedAtUtc, attempt);
      expect(fetched.attemptedAtUtc.isUtc, isTrue);
      expect(fetched.success, isFalse);
      expect(fetched.payloadSizeKb, 12);
      expect(fetched.payloadCount, 6);
      expect(fetched.retryCount, 1);
      expect(fetched.error, 'transport_exception');
    });

    test('fetchUploadLogById returns null when the log does not exist', () async {
      final fetched = await repo.fetchUploadLogById(20260519120);

      expect(fetched, isNull);
    });

    test('fetchRecentUploadLogs excludes rows older than daysBack', () async {
      final oldAttemptMs = DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch;
      await db()!
          .into(db()!.telemetryUploadLog)
          .insert(
            TelemetryUploadLogCompanion.insert(
              id: const Value(2000010100),
              attemptedAtMs: oldAttemptMs,
              success: true,
              payloadSizeKb: 0,
            ),
          );
      final now = DateTime.now().toUtc();
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(now, success: true),
          attemptedAtUtc: now,
          success: true,
          payloadSizeKb: 0,
        ),
      );

      final logs = await repo.fetchRecentUploadLogs(daysBack: 7, limit: 10);
      expect(logs.length, 1);
      expect(logs.single.id, isNot(2000010100));
      expect(logs.single.datetime.millisecondsSinceEpoch, isNot(oldAttemptMs));
    });

    test('pruneUploadLogs removes rows older than the cutoff', () async {
      final oldAttemptMs = DateTime.now().toUtc().subtract(const Duration(days: 11)).millisecondsSinceEpoch;
      await db()!
          .into(db()!.telemetryUploadLog)
          .insert(
            TelemetryUploadLogCompanion.insert(
              id: const Value(2000010100),
              attemptedAtMs: oldAttemptMs,
              success: true,
              payloadSizeKb: 0,
            ),
          );
      final now = DateTime.now().toUtc();
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(now, success: true),
          attemptedAtUtc: now,
          success: true,
          payloadSizeKb: 0,
        ),
      );

      await repo.pruneUploadLogs(DateTime.now().toUtc().subtract(const Duration(days: 10)));

      final rows = await db()!.select(db()!.telemetryUploadLog).get();
      expect(rows.length, 1);
      expect(rows.single.attemptedAtMs, isNot(oldAttemptMs));
    });

    test('deleteAllUploadLogs removes logs without changing queued payloads', () async {
      final attempt = DateTime.now().toUtc();
      await repo.add(_observation('pending'));
      await repo.appendUploadLog(
        core_domain.UploadLog(
          id: core_domain.UploadLog.generateIdFromUtcTime(attempt, success: true),
          attemptedAtUtc: attempt,
          success: true,
          payloadSizeKb: 1,
        ),
      );

      await repo.deleteAllUploadLogs();

      expect(await repo.fetchRecentUploadLogs(), isEmpty);
      expect(await repo.pendingCount(), 1);
    });

    test('operations return empty results or leave stored data untouched while the database is unavailable', () async {
      final now = DateTime.now().toUtc();
      final observation = _observation('pending');
      final log = core_domain.UploadLog(
        id: core_domain.UploadLog.generateIdFromUtcTime(now, success: true),
        attemptedAtUtc: now,
        success: true,
        payloadSizeKb: 1,
      );
      await repo.add(observation);
      await repo.appendUploadLog(log);
      final unavailable = DriftTelemetryQueue(() => null);

      expect(await unavailable.fetchReady(), isEmpty);
      expect(await unavailable.fetchRecent(), isEmpty);
      expect(await unavailable.pendingCount(), 0);
      expect(await unavailable.fetchRecentUploadLogs(), isEmpty);
      expect(await unavailable.fetchUploadLogById(log.id), isNull);
      expect(await unavailable.watchLatestUploadLog().toList(), [null]);

      await unavailable.add(_observation('ignored'));
      await unavailable.markUploadedBatch([observation.id]);
      await unavailable.pruneExpired(now.add(const Duration(days: 1)));
      await unavailable.appendUploadLog(
        core_domain.UploadLog(id: log.id, attemptedAtUtc: now, success: true, payloadSizeKb: 10),
      );
      await unavailable.pruneUploadLogs(now.add(const Duration(days: 1)));
      await unavailable.deleteAllUploadLogs();
      await unavailable.reset();

      expect((await repo.fetchReady()).map((row) => row.observation), [observation]);
      expect((await repo.fetchUploadLogById(log.id))?.payloadSizeKb, 1);
    });

    test('reset clears observations and logs and allows the same queue to accept new data', () async {
      final uploaded = _observation('uploaded');
      final pending = _observation('pending');
      final attempt = DateTime.now().toUtc();
      final log = core_domain.UploadLog(
        id: core_domain.UploadLog.generateIdFromUtcTime(attempt, success: true),
        attemptedAtUtc: attempt,
        success: true,
        payloadSizeKb: 1,
      );
      await repo.add(uploaded);
      await repo.markUploadedBatch([uploaded.id]);
      await repo.add(pending);
      await repo.appendUploadLog(log);

      await repo.reset();

      expect(await repo.fetchRecent(), isEmpty);
      expect(await repo.fetchUploadLogById(log.id), isNull);
      await repo.add(uploaded);
      await repo.appendUploadLog(log);
      expect((await repo.fetchReady()).map((row) => row.observation), [uploaded]);
      expect((await repo.fetchRecentUploadLogs()).single.id, log.id);
    });
  });
}
