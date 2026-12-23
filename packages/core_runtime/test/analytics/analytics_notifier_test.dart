import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/analytics/analytics_notifier.dart';
import 'package:core_runtime/database/app_database.dart';
import 'package:core_runtime/insight/insight_notifier.dart';
import 'package:core_runtime/observation/interest_area_notifier.dart';
import 'package:core_runtime/observation/observation_notifier.dart' as runtime;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_vision/flutter_vision.dart' as vision;

core_domain.Observation _observation({
  required int hour,
  required int minute,
  int year = 2026,
  int month = 10,
  int day = 16,
  core_domain.ObservationGranularity granularity = core_domain.ObservationGranularity.minutes5,
  int frameCount = 1,
  core_domain.Target target = core_domain.Target.people,
}) {
  return core_domain.Observation(
    target: target,
    granularity: granularity,
    year: year,
    month: month,
    day: day,
    hour: hour,
    minute: minute,
    confidenceSum: 0,
    confidenceSampleCount: 0,
    coveredSeconds: 300,
    areas: const [],
    frameCount: frameCount,
  );
}

Uint8List _gzipJson(String json) => Uint8List.fromList(GZipCodec().encode(utf8.encode(json)));

core_domain.DaySummary _decodeSummary(DayFileData row) {
  final json = utf8.decode(GZipCodec().decode(row.data));
  return core_domain.DaySummary.fromJson(jsonDecode(json) as Map<String, dynamic>);
}

void main() {
  late Directory tempDirectory;
  late String databasePath;
  late AppDatabase database;
  late AppDatabaseFun openedDatabaseFactory;
  late AppDatabaseFun activeDatabaseFactory;
  late ProviderContainer container;
  late AnalyticsNotifier notifier;
  late int nowMs;

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('analytics_notifier_test_');
    databasePath = '${tempDirectory.path}${Platform.pathSeparator}analytics.db';
    openedDatabaseFactory = await AppDatabase.open(filePath: databasePath);
    database = openedDatabaseFactory()!;
    activeDatabaseFactory = () => database;
    nowMs = DateTime.utc(2026, 10, 16).millisecondsSinceEpoch;
    container = ProviderContainer(
      overrides: [
        analyticsProvider.overrideWith(
          () => AnalyticsNotifier(
            databaseFactory: () => activeDatabaseFactory(),
            nowProvider: () => DateTime.fromMillisecondsSinceEpoch(nowMs, isUtc: true),
          ),
        ),
      ],
    );
    notifier = container.read(analyticsProvider.notifier);
  });

  tearDown(() async {
    container.dispose();
    await database.close();
    await AppDatabase.removeFile(filePath: databasePath);
    if (await tempDirectory.exists()) await tempDirectory.delete(recursive: true);
  });

  Future<DayFileData?> readDay(
    String businessDate, {
    core_domain.Target target = core_domain.Target.people,
  }) {
    return (database.select(database.dayFile)
          ..where((row) => row.businessDate.equals(businessDate))
          ..where((row) => row.target.equals(target.name)))
        .getSingleOrNull();
  }

  group('AnalyticsNotifier', () {
    test('reports unavailable storage and can save after the database becomes available', () async {
      const target = core_domain.Target.people;
      final observation = _observation(hour: 10, minute: 0);
      final date = DateTime(2026, 10, 16);
      activeDatabaseFactory = () => null;

      await expectLater(notifier.add(observation), throwsStateError);
      await expectLater(notifier.getObservationsForDateRange(from: date, to: date), throwsStateError);
      expect(await notifier.getDaySummary(2026, 10, 16, target), isNull);
      expect(await notifier.getMonthSummary(2026, 10, target), isNull);
      expect(await notifier.getYearSummary(2026, target), isNull);
      expect(container.read(analyticsProvider).lastUpdatedUtc, isNull);

      activeDatabaseFactory = () => database;
      await notifier.add(observation);
      expect((await notifier.getDaySummary(2026, 10, 16, target))?.fiveMinuteObservations.single, observation);
      expect(container.read(analyticsProvider).lastUpdatedUtc?.millisecondsSinceEpoch, nowMs);
    });

    test('a completed observation becomes saved history while Insight shows the new live window', () async {
      final start = DateTime(2026, 10, 16, 10);
      var now = start;
      final engines = ProviderContainer(
        overrides: [
          core_domain.appProvider.overrideWith(_TestAppNotifier.new),
          core_domain.observationServiceProvider.overrideWith((ref) => ref.read(runtime.observationProvider.notifier)),
          core_domain.analyticsServiceProvider.overrideWith((ref) => ref.read(analyticsProvider.notifier)),
          core_domain.insightServiceProvider.overrideWith((ref) => ref.read(insightProvider.notifier)),
          core_domain.insightStateProvider.overrideWith((ref) => ref.watch(insightProvider)),
          runtime.observationProvider.overrideWith(
            () =>
                runtime.ObservationNotifier(nowProvider: () => now, monotonicNowProvider: () => now.difference(start)),
          ),
          analyticsProvider.overrideWith(
            () => AnalyticsNotifier(databaseFactory: () => database, nowProvider: () => now),
          ),
          insightProvider.overrideWith(() => InsightNotifier(nowProvider: () => now)),
        ],
      );
      addTearDown(engines.dispose);
      await engines.read(core_domain.appProvider.future);

      final observation = engines.read(core_domain.observationServiceProvider);
      final analytics = engines.read(core_domain.analyticsServiceProvider);
      final insight = engines.read(core_domain.insightServiceProvider);
      final areas = engines.read(interestAreaProvider.notifier);
      const area = core_domain.InterestArea(
        id: 1,
        name: 'Entrance',
        points: [
          core_domain.PointData(dx: -10, dy: -10),
          core_domain.PointData(dx: 10, dy: -10),
          core_domain.PointData(dx: 10, dy: 10),
          core_domain.PointData(dx: -10, dy: 10),
        ],
      );
      final track = vision.TrackedObject.create(
        trackId: 1,
        box: const Rect.fromLTWH(0, 0, 0, 0),
        confidenceRatio: 0.9,
        classId: 0,
        embeddingColor: const Color(0xFF000000),
        activated: true,
        hitStreak: 1,
        trackletId: 1,
        initialCenterX: 0,
        initialCenterY: 0,
        startTime: start.millisecondsSinceEpoch,
      );
      observation.start();
      areas.start([area]);
      areas.startEditing(videoWidth: 640, videoHeight: 480);
      areas.updateSelectedAreaName('Main entrance');
      observation.processFrame([track], 0);
      await insight.onObservationChanged();
      expect(engines.read(core_domain.insightStateProvider).recentHourTotal?.frameCount, 1);
      expect(await insight.getObservationsFromToday(), isNull);

      final completedWindow = observation.fiveMinuteObservations.first;
      now = start.add(const Duration(minutes: 5));
      observation.processFrame(<vision.TrackedObject>[], 0);
      final completed = await completedWindow;
      await analytics.add(completed);
      await insight.onFiveMinuteObservationCompleted(completed);

      expect(completed.minute, 0);
      expect(completed.frameCount, 1);
      final entrance = completed.areas.singleWhere((activity) => activity.areaId == area.id);
      expect(entrance.areaName, 'Main entrance');
      expect((await insight.getObservationsFromToday())?.single, completed);
      final dashboard = engines.read(core_domain.insightStateProvider);
      expect(dashboard.todaySeries?.single, completed);
      expect(dashboard.recentHourObservations?.map((item) => item.minute), [0, 5]);
      expect(dashboard.recentHourTotal?.frameCount, 2);
    });

    test('reads original five-minute observations from both targets across an inclusive date range', () async {
      final first = _observation(day: 13, hour: 23, minute: 55, frameCount: 29);
      final vehicle = _observation(day: 15, hour: 0, minute: 0, target: core_domain.Target.vehicle);
      final person = _observation(day: 15, hour: 0, minute: 5);
      for (final observation in [
        person,
        vehicle,
        first,
        _observation(day: 12, hour: 23, minute: 55),
        _observation(day: 16, hour: 0, minute: 0),
      ]) {
        await notifier.add(observation);
      }

      expect(await notifier.getObservationsForDateRange(from: DateTime(2026, 10, 13, 23), to: DateTime(2026, 10, 15)), [
        first,
        vehicle,
        person,
      ]);
      expect(
        await notifier.getObservationsForDateRange(from: DateTime(2026, 10, 14), to: DateTime(2026, 10, 14)),
        isEmpty,
      );
    });

    test('rejects a reversed or future observation export range', () async {
      final today = DateTime(2026, 10, 16);
      final tomorrow = DateTime(2026, 10, 17);
      await expectLater(notifier.getObservationsForDateRange(from: today, to: tomorrow), throwsArgumentError);
      await expectLater(
        notifier.getObservationsForDateRange(from: today, to: DateTime(2026, 10, 15)),
        throwsArgumentError,
      );
    });

    test('fails the export if a matching DayFile is unreadable', () async {
      await notifier.add(_observation(day: 15, hour: 0, minute: 0));
      await notifier.add(_observation(hour: 0, minute: 0));
      await (database.update(
        database.dayFile,
      )..where((row) => row.businessDate.equals('2026-10-16'))).write(DayFileCompanion(data: Value(_gzipJson('{}'))));

      await expectLater(
        notifier.getObservationsForDateRange(from: DateTime(2026, 10, 15), to: DateTime(2026, 10, 16)),
        throwsFormatException,
      );
    });

    test('creates a DayFile for a valid five-minute observation', () async {
      await notifier.add(_observation(hour: 10, minute: 0));

      final row = await readDay('2026-10-16');
      expect(row, isNotNull);
      final savedRow = row!;
      expect(savedRow.year, 2026);
      expect(savedRow.month, 10);
      expect(savedRow.day, 16);
      expect(savedRow.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(savedRow.createdAtMs, nowMs);
      expect(savedRow.updatedAtMs, nowMs);
      expect(savedRow.data.take(2).toList(), [0x1f, 0x8b]);
      final summary = _decodeSummary(savedRow);
      expect(summary.fiveMinuteObservations, hasLength(1));
      expect(savedRow.data.length, lessThan(utf8.encode(jsonEncode(summary.toJson())).length));
      final matchingRows =
          await (database.select(database.dayFile)
                ..where((dayFile) => dayFile.year.equals(2026))
                ..where((dayFile) => dayFile.month.equals(10))
                ..where((dayFile) => dayFile.day.equals(16)))
              .get();
      expect(matchingRows, [savedRow]);
    });

    test('updates an existing day and recalculates hourly and daily summaries', () async {
      await notifier.add(_observation(hour: 10, minute: 0, frameCount: 2));
      final original = (await readDay('2026-10-16'))!;
      nowMs += 100;

      await notifier.add(_observation(hour: 10, minute: 5, frameCount: 3));

      final updated = (await readDay('2026-10-16'))!;
      final summary = _decodeSummary(updated);
      expect(summary.fiveMinuteObservations, hasLength(2));
      expect(summary.hourlyTotals, hasLength(1));
      expect(summary.hourlyTotals.single.frameCount, 5);
      expect(summary.dailyTotal.frameCount, 5);
      expect(updated.createdAtMs, original.createdAtMs);
      expect(updated.updatedAtMs, nowMs);
      expect(updated.data, isNot(original.data));
    });

    test('creates separate DayFiles for different business dates', () async {
      await notifier.add(_observation(hour: 23, minute: 55));
      await notifier.add(_observation(year: 2026, month: 10, day: 17, hour: 0, minute: 0));

      expect(await readDay('2026-10-16'), isNotNull);
      expect(await readDay('2026-10-17'), isNotNull);
      expect(await database.select(database.dayFile).get(), hasLength(2));
    });

    test('keeps the first observation for each target when a fall-back wall-clock slot repeats', () async {
      await notifier.add(_observation(year: 2026, month: 11, day: 1, hour: 1, minute: 0, frameCount: 3));
      await notifier.add(_observation(year: 2026, month: 11, day: 1, hour: 1, minute: 0, frameCount: 5));
      final peopleRow = (await readDay('2026-11-01'))!;
      nowMs += 100;
      await notifier.add(
        _observation(year: 2026, month: 11, day: 1, hour: 1, minute: 0, frameCount: 7, target: core_domain.Target.vehicle),
      );
      await notifier.add(
        _observation(year: 2026, month: 11, day: 1, hour: 1, minute: 0, frameCount: 9, target: core_domain.Target.vehicle),
      );

      final people = await notifier.getDaySummary(2026, 11, 1, core_domain.Target.people);
      final vehicles = await notifier.getDaySummary(2026, 11, 1, core_domain.Target.vehicle);

      expect(people?.dailyTotal.frameCount, 3);
      expect(vehicles?.dailyTotal.frameCount, 7);
      expect((await readDay('2026-11-01'))?.data, peopleRow.data);
      expect(await database.select(database.dayFile).get(), hasLength(2));
    });

    test('retrieves and decodes a DaySummary by business date', () async {
      await notifier.add(_observation(hour: 10, minute: 0, frameCount: 8));

      final summary = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);

      expect(summary, isNotNull);
      expect(summary!.businessDate, '2026-10-16');
      expect(summary.dailyTotal.frameCount, 8);
    });

    test('deserializes defaulted optional fields and ignores unknown JSON fields', () async {
      final summary = const core_domain.SummaryBuilder().createDaySummary(_observation(hour: 10, minute: 0));
      final json = jsonDecode(jsonEncode(summary.toJson())) as Map<String, dynamic>;
      json['futureDayField'] = 'ignored';
      final observations = <Map<String, dynamic>>[
        json['dailyTotal'] as Map<String, dynamic>,
        ...(json['hourlyTotals'] as List<dynamic>).cast<Map<String, dynamic>>(),
        ...(json['fiveMinuteObservations'] as List<dynamic>).cast<Map<String, dynamic>>(),
      ];
      for (final observation in observations) {
        observation
          ..remove('confidenceSum')
          ..remove('confidenceSampleCount')
          ..remove('coveredSeconds')
          ..['futureObservationField'] = true;
      }
      (json['fiveMinuteObservations'] as List<dynamic>).single.remove('granularity');

      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(json)),
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
            ),
          );

      final decoded = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);
      expect(decoded, isNotNull);
      expect(decoded!.fiveMinuteObservations.single.granularity, core_domain.ObservationGranularity.minutes5);
      expect(decoded.fiveMinuteObservations.single.confidenceSum, 0);
      expect(decoded.fiveMinuteObservations.single.confidenceSampleCount, 0);
      expect(decoded.fiveMinuteObservations.single.coveredSeconds, 0);
    });

    test('rejects a DayFile missing its required summary Target', () async {
      final json = const core_domain.SummaryBuilder().createDaySummary(_observation(hour: 10, minute: 0)).toJson()
        ..remove('target');
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(json)),
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);
    });

    test('rejects a DayFile missing its required measurement Target', () async {
      final json = jsonDecode(
        jsonEncode(const core_domain.SummaryBuilder().createDaySummary(_observation(hour: 10, minute: 0)).toJson()),
      ) as Map<String, dynamic>;
      ((json['fiveMinuteObservations'] as List<dynamic>).single as Map<String, dynamic>).remove('target');
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(json)),
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);
    });

    test('rejects a DayFile whose target does not match its key', () async {
      final summary = const core_domain.SummaryBuilder().createDaySummary(
        _observation(hour: 10, minute: 0, target: core_domain.Target.vehicle),
      );
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(summary.toJson())),
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);
    });

    test('caches today and invalidates the cache when a today observation is added', () async {
      await notifier.add(_observation(hour: 10, minute: 0, frameCount: 3));

      final first = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);
      await (database.delete(database.dayFile)..where((row) => row.businessDate.equals('2026-10-16'))).go();

      final cached = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);
      expect(identical(cached, first), isTrue);

      await notifier.add(_observation(hour: 10, minute: 5, frameCount: 5));
      final refreshed = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);

      expect(refreshed, isNotNull);
      expect(refreshed!.fiveMinuteObservations, hasLength(1));
      expect(refreshed.dailyTotal.frameCount, 5);
    });

    test('does not cache historical day summaries', () async {
      await notifier.add(_observation(year: 2025, month: 10, day: 16, hour: 10, minute: 0));

      expect(await notifier.getDaySummary(2025, 10, 16, core_domain.Target.people), isNotNull);
      await (database.delete(database.dayFile)..where((row) => row.businessDate.equals('2025-10-16'))).go();

      expect(await notifier.getDaySummary(2025, 10, 16, core_domain.Target.people), isNull);
    });

    test('does not cache a missing today summary', () async {
      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);

      final summary = const core_domain.SummaryBuilder().createDaySummary(_observation(hour: 10, minute: 0));
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(summary.toJson())),
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNotNull);
    });

    test('rejects invalid integer date components', () async {
      await expectLater(notifier.getDaySummary(2026, 2, 30, core_domain.Target.people), throwsArgumentError);
      await expectLater(notifier.getMonthSummary(2026, 13, core_domain.Target.people), throwsArgumentError);
      await expectLater(notifier.getYearSummary(999, core_domain.Target.people), throwsArgumentError);
    });

    test('builds the current month summary from its available days', () async {
      await notifier.add(_observation(hour: 10, minute: 0, day: 16, frameCount: 3));
      await notifier.add(_observation(hour: 11, minute: 0, day: 17, frameCount: 5));

      final summary = await notifier.getMonthSummary(2026, 10, core_domain.Target.people);

      expect(summary, isNotNull);
      expect(summary!.businessDate, '2026-10');
      expect(summary.dailyTotals.map((observation) => observation.day), [16, 17]);
      expect(summary.monthlyTotal.frameCount, 8);
      expect(await database.select(database.monthFile).get(), isEmpty);
    });

    test('builds and caches a historical month, then returns the cached summary', () async {
      await notifier.add(_observation(year: 2025, month: 9, day: 2, hour: 10, minute: 0, frameCount: 3));

      final built = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);

      expect(built, isNotNull);
      expect(built!.monthlyTotal.frameCount, 3);
      final saved =
          await (database.select(database.monthFile)
                ..where((row) => row.year.equals(2025))
                ..where((row) => row.month.equals(9)))
              .getSingle();
      expect(saved.year, 2025);
      expect(saved.month, 9);
      expect(saved.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(saved.data.take(2).toList(), [0x1f, 0x8b]);

      await notifier.add(_observation(year: 2025, month: 9, day: 2, hour: 10, minute: 5, frameCount: 4));
      final cached = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);

      expect(cached!.monthlyTotal.frameCount, 3);
    });

    test('builds and caches a historical year from available months', () async {
      await notifier.add(_observation(year: 2025, month: 1, day: 2, hour: 10, minute: 0, frameCount: 3));
      await notifier.add(_observation(year: 2025, month: 3, day: 4, hour: 10, minute: 0, frameCount: 5));

      final summary = await notifier.getYearSummary(2025, core_domain.Target.people);

      expect(summary, isNotNull);
      expect(summary!.businessDate, '2025');
      expect(summary.monthlyTotals.map((observation) => observation.month), [1, 3]);
      expect(summary.yearlyTotal.frameCount, 8);
      final saved = await (database.select(database.yearFile)..where((row) => row.year.equals(2025))).getSingle();
      expect(saved.year, 2025);
      expect(saved.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(saved.data.take(2).toList(), [0x1f, 0x8b]);
    });

    test('reads older MonthFile and YearFile metadata', () async {
      await notifier.add(_observation(year: 2025, month: 9, day: 2, hour: 10, minute: 0, frameCount: 3));
      await (database.update(database.dayFile)..where((row) => row.businessDate.equals('2025-09-02'))).write(
        const DayFileCompanion(schemaVersion: Value(core_domain.kObservationStorageSchemaVersion - 1)),
      );
      final month = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);
      final year = await notifier.getYearSummary(2025, core_domain.Target.people);
      expect(month?.monthlyTotal.frameCount, 3);
      expect(year?.yearlyTotal.frameCount, 3);

      await (database.update(database.monthFile)
            ..where((row) => row.year.equals(2025))
            ..where((row) => row.month.equals(9)))
          .write(const MonthFileCompanion(schemaVersion: Value(core_domain.kObservationStorageSchemaVersion - 1)));
      await (database.update(database.yearFile)..where((row) => row.year.equals(2025))).write(
        const YearFileCompanion(schemaVersion: Value(core_domain.kObservationStorageSchemaVersion - 1)),
      );

      expect((await notifier.getMonthSummary(2025, 9, core_domain.Target.people))?.monthlyTotal.frameCount, 3);
      expect((await notifier.getYearSummary(2025, core_domain.Target.people))?.yearlyTotal.frameCount, 3);
    });

    test('rebuilds invalid derived MonthFile and YearFile data from lower-level summaries', () async {
      await notifier.add(_observation(year: 2025, month: 9, day: 2, hour: 10, minute: 0, frameCount: 3));
      await notifier.getMonthSummary(2025, 9, core_domain.Target.people);
      await notifier.getYearSummary(2025, core_domain.Target.people);
      await (database.update(database.monthFile)
            ..where((row) => row.year.equals(2025))
            ..where((row) => row.month.equals(9)))
          .write(MonthFileCompanion(data: Value(_gzipJson('{}'))));
      await (database.update(
        database.yearFile,
      )..where((row) => row.year.equals(2025))).write(YearFileCompanion(data: Value(_gzipJson('{}'))));

      final month = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);
      final year = await notifier.getYearSummary(2025, core_domain.Target.people);
      final monthRow = await (database.select(database.monthFile)..where((row) => row.month.equals(9))).getSingle();
      final yearRow = await (database.select(database.yearFile)..where((row) => row.year.equals(2025))).getSingle();

      expect(month?.monthlyTotal.frameCount, 3);
      expect(year?.yearlyTotal.frameCount, 3);
      expect(monthRow.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(yearRow.schemaVersion, core_domain.kObservationStorageSchemaVersion);
    });

    test('does not cache incomplete month or year rebuilds after unreadable source data', () async {
      await notifier.add(_observation(year: 2025, month: 9, day: 2, hour: 10, minute: 0, frameCount: 3));
      await notifier.add(_observation(year: 2025, month: 9, day: 3, hour: 10, minute: 0, frameCount: 4));
      await (database.update(database.dayFile)..where((row) => row.businessDate.equals('2025-09-03'))).write(
        DayFileCompanion(data: Value(_gzipJson('{not-json'))),
      );

      final partialMonth = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);
      final partialYear = await notifier.getYearSummary(2025, core_domain.Target.people);

      expect(partialMonth?.monthlyTotal.frameCount, 3);
      expect(partialYear?.yearlyTotal.frameCount, 3);
      expect(await database.select(database.monthFile).get(), isEmpty);
      expect(await database.select(database.yearFile).get(), isEmpty);

      final restoredDay = const core_domain.SummaryBuilder().createDaySummary(
        _observation(year: 2025, month: 9, day: 3, hour: 10, minute: 0, frameCount: 4),
      );
      await (database.update(database.dayFile)..where((row) => row.businessDate.equals('2025-09-03'))).write(
        DayFileCompanion(data: Value(_gzipJson(jsonEncode(restoredDay.toJson())))),
      );

      final refreshedMonth = await notifier.getMonthSummary(2025, 9, core_domain.Target.people);
      final refreshedYear = await notifier.getYearSummary(2025, core_domain.Target.people);

      expect(refreshedMonth?.monthlyTotal.frameCount, 7);
      expect(refreshedYear?.yearlyTotal.frameCount, 7);
      expect(await database.select(database.monthFile).get(), hasLength(1));
      expect(await database.select(database.yearFile).get(), hasLength(1));
    });

    test('rebuilds the current year and does not cache it', () async {
      await notifier.add(_observation(year: 2026, month: 10, day: 16, hour: 10, minute: 0, frameCount: 3));

      final first = await notifier.getYearSummary(2026, core_domain.Target.people);
      await notifier.add(_observation(year: 2026, month: 10, day: 17, hour: 10, minute: 0, frameCount: 5));
      final second = await notifier.getYearSummary(2026, core_domain.Target.people);

      expect(first!.yearlyTotal.frameCount, 3);
      expect(second!.yearlyTotal.frameCount, 8);
      expect(await database.select(database.yearFile).get(), isEmpty);
    });

    test('returns null and preserves invalid stored DayFile data on read', () async {
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson('{}'),
              schemaVersion: core_domain.kObservationStorageSchemaVersion + 1,
              createdAtMs: 10,
              updatedAtMs: 20,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);

      final row = (await readDay('2026-10-16'))!;
      expect(row.schemaVersion, core_domain.kObservationStorageSchemaVersion + 1);
      expect(utf8.decode(GZipCodec().decode(row.data)), '{}');
    });

    test('uses the aggregator identity result to skip duplicate DayFile writes', () async {
      final first = _observation(hour: 10, minute: 0, frameCount: 2);
      await notifier.add(first);
      final original = (await readDay('2026-10-16'))!;
      nowMs += 100;
      final repeated = _observation(hour: 10, minute: 0, frameCount: 200);
      final summary = _decodeSummary(original);

      expect(identical(const core_domain.SummaryBuilder().addObservationToDay(summary, repeated), summary), isTrue);

      await notifier.add(repeated);

      final unchanged = (await readDay('2026-10-16'))!;
      expect(unchanged, original);
      expect(_decodeSummary(unchanged).dailyTotal.frameCount, 2);
    });

    test('rejects granularities other than five minutes', () async {
      final hourly = _observation(hour: 10, minute: -1, granularity: core_domain.ObservationGranularity.hour);

      await expectLater(notifier.add(hourly), throwsArgumentError);
      expect(await database.select(database.dayFile).get(), isEmpty);
    });

    test('reads older DayFile metadata and updates it with the current storage version', () async {
      const olderVersion = core_domain.kObservationStorageSchemaVersion - 1;
      final savedSummary = const core_domain.SummaryBuilder().createDaySummary(
        _observation(hour: 10, minute: 0, frameCount: 2),
      );
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: _gzipJson(jsonEncode(savedSummary.toJson())),
              schemaVersion: olderVersion,
              createdAtMs: 10,
              updatedAtMs: 20,
            ),
          );

      final loaded = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);
      expect(loaded?.dailyTotal.frameCount, 2);

      await notifier.add(_observation(hour: 10, minute: 5, frameCount: 4));

      final row = (await readDay('2026-10-16'))!;
      expect(row.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(row.createdAtMs, 10);
      expect(row.updatedAtMs, nowMs);
      expect(_decodeSummary(row).dailyTotal.frameCount, 6);
    });

    test('does not overwrite an unreadable DayFile when adding an observation', () async {
      final originalData = _gzipJson('{not-json');
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: originalData,
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: 10,
              updatedAtMs: 20,
            ),
          );

      expect(await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people), isNull);
      await expectLater(notifier.add(_observation(hour: 10, minute: 0, frameCount: 5)), throwsFormatException);

      final row = (await readDay('2026-10-16'))!;
      expect(row.schemaVersion, core_domain.kObservationStorageSchemaVersion);
      expect(row.createdAtMs, 10);
      expect(row.updatedAtMs, 20);
      expect(row.data, originalData);
    });

    test('does not let an unreadable DayFile for another target block persistence', () async {
      final originalData = _gzipJson('{not-json');
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.vehicle.name,
              year: 2026,
              month: 10,
              day: 16,
              data: originalData,
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: 10,
              updatedAtMs: 20,
            ),
          );

      await notifier.add(_observation(hour: 10, minute: 0, frameCount: 5));

      final people = await notifier.getDaySummary(2026, 10, 16, core_domain.Target.people);
      final vehicleRow = await readDay('2026-10-16', target: core_domain.Target.vehicle);
      expect(people?.dailyTotal.frameCount, 5);
      expect(vehicleRow?.data, originalData);
    });

    test('does not overwrite a DayFile with a mismatched business date', () async {
      final wrongDate = const core_domain.SummaryBuilder().createDaySummary(
        _observation(year: 2026, month: 10, day: 17, hour: 10, minute: 0),
      );
      final originalData = _gzipJson(jsonEncode(wrongDate.toJson()));
      await database
          .into(database.dayFile)
          .insert(
            DayFileCompanion.insert(
              businessDate: '2026-10-16',
              target: core_domain.Target.people.name,
              year: 2026,
              month: 10,
              day: 16,
              data: originalData,
              schemaVersion: core_domain.kObservationStorageSchemaVersion,
              createdAtMs: 10,
              updatedAtMs: 20,
            ),
          );

      await expectLater(notifier.add(_observation(hour: 10, minute: 0, frameCount: 6)), throwsFormatException);

      final row = (await readDay('2026-10-16'))!;
      expect(row.createdAtMs, 10);
      expect(row.updatedAtMs, 20);
      expect(row.data, originalData);
    });

    test('persists concurrent additions for different business dates', () async {
      await Future.wait([
        notifier.add(_observation(hour: 10, minute: 0)),
        notifier.add(_observation(year: 2026, month: 10, day: 17, hour: 10, minute: 0)),
      ]);

      final firstDay = _decodeSummary((await readDay('2026-10-16'))!);
      final secondDay = _decodeSummary((await readDay('2026-10-17'))!);
      expect(firstDay.fiveMinuteObservations, hasLength(1));
      expect(secondDay.fiveMinuteObservations, hasLength(1));
    });

    test('persists concurrent additions for the same slot across targets', () async {
      await Future.wait([
        notifier.add(_observation(hour: 10, minute: 0, frameCount: 3)),
        notifier.add(_observation(hour: 10, minute: 0, frameCount: 5, target: core_domain.Target.vehicle)),
      ]);

      final rows = await database.select(database.dayFile).get();
      final peopleSummary = _decodeSummary((await readDay('2026-10-16'))!);
      final vehicleSummary = _decodeSummary(
        (await readDay('2026-10-16', target: core_domain.Target.vehicle))!,
      );
      expect(rows, hasLength(2));
      expect(peopleSummary.dailyTotal.frameCount, 3);
      expect(vehicleSummary.dailyTotal.frameCount, 5);
    });

    test('preserves concurrent additions to different slots for the same target', () async {
      await Future.wait([
        notifier.add(_observation(hour: 10, minute: 0, frameCount: 3)),
        notifier.add(_observation(hour: 10, minute: 5, frameCount: 5)),
      ]);

      final summary = _decodeSummary((await readDay('2026-10-16'))!);
      expect(summary.fiveMinuteObservations, hasLength(2));
      expect(summary.dailyTotal.frameCount, 8);
    });

    test('a failed addition does not prevent a later addition', () async {
      var factoryCalls = 0;
      activeDatabaseFactory = () {
        factoryCalls++;
        return factoryCalls == 1 ? null : database;
      };

      await expectLater(notifier.add(_observation(hour: 10, minute: 0)), throwsStateError);
      await notifier.add(_observation(hour: 10, minute: 5));

      final summary = _decodeSummary((await readDay('2026-10-16'))!);
      expect(summary.fiveMinuteObservations.map((item) => item.minute), [5]);
    });
  });
}

class _TestAppNotifier extends core_domain.AppNotifier {
  @override
  Future<core_domain.AppState> build() async => const core_domain.AppState();
}
