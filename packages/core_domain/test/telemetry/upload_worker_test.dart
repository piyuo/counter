import 'dart:convert';

import 'package:core_domain/model/area_activity.dart';
import 'package:core_domain/model/observation.dart';
import 'package:core_domain/model/observation_granularity.dart';
import 'package:core_domain/state/models/data_server.dart';
import 'package:core_domain/state/models/detection_params.dart';
import 'package:core_domain/state/models/upload_config.dart';
import 'package:core_domain/telemetry/models/queued_observation.dart';
import 'package:core_domain/telemetry/models/telemetry_response.dart';
import 'package:core_domain/telemetry/models/upload_log.dart';
import 'package:core_domain/telemetry/models/upload_log_list.dart';
import 'package:core_domain/telemetry/models/upload_session.dart';
import 'package:core_domain/telemetry/response_worker.dart';
import 'package:core_domain/telemetry/services/telemetry_queue.dart';
import 'package:core_domain/telemetry/services/telemetry_transport.dart';
import 'package:core_domain/telemetry/upload_worker.dart';
import 'package:flutter_test/flutter_test.dart';

Observation _observation({
  Target target = Target.people,
  int date = 20260101,
  int time = 0,
  List<AreaActivity> areas = const [],
}) {
  final month = date ~/ 100 % 100;
  final day = date % 100;
  return Observation(
    target: target,
    granularity: ObservationGranularity.minutes5,
    year: date ~/ 10000,
    month: month,
    day: day,
    hour: time ~/ 100,
    minute: time % 100,
    confidenceSampleCount: 0,
    coveredSeconds: 0,
    areas: areas,
    frameCount: 0,
  );
}

QueuedObservation _pending(String testSeed, {DateTime? createdAt, Observation? payload}) {
  final seedMinutes = testSeed.codeUnits.fold<int>(0, (total, unit) => total + unit) % 1440;
  final time = (seedMinutes ~/ 60) * 100 + seedMinutes % 60;
  return QueuedObservation(
    observation: payload ?? _observation(time: time),
    createdAtUtc: createdAt ?? DateTime.utc(2099, 1, 1),
  );
}

UploadConfig _deliveryConfig() => UploadConfig();

UploadSession _config({DataServer? dataServer}) => UploadSession(
  config: _deliveryConfig(),
  dataServer: dataServer ?? const DataServer.personalCustom(url: 'https://example.com/api'),
  deviceId: 'device-1',
  bearerToken: 'tok_test',
);

class _StubQueue implements TelemetryQueue {
  final _rows = <QueuedObservation>[];
  final _deliveryLogsById = <int, UploadLog>{};
  final _successfulIds = <int>{};
  final fetchLimits = <int>[];
  DateTime? lastPrunedBefore;
  DateTime? lastDeliveryLogPrunedBefore;
  bool failPayloadPruning = false;
  bool failLogPruning = false;
  bool failLogWrite = false;

  void seed(QueuedObservation row) => _rows.add(row);

  @override
  Future<void> add(Observation observation) async {
    _rows.add(_pending(observation.id.toString(), payload: observation));
  }

  @override
  Future<List<QueuedObservation>> fetchReady({int limit = 10}) async {
    fetchLimits.add(limit);
    return _rows.take(limit).toList();
  }

  @override
  Future<void> appendUploadLog(UploadLog log) async {
    if (failLogWrite) throw StateError('upload log write failed');
    _deliveryLogsById[log.id] = log;
  }

  @override
  Future<List<UploadLogList>> fetchRecentUploadLogs({int daysBack = 7, int limit = 500}) async {
    final logs = _deliveryLogsById.values.toList(growable: false)
      ..sort((a, b) => b.attemptedAtUtc.compareTo(a.attemptedAtUtc));
    return logs
        .map(
          (log) => UploadLogList(
            id: log.id,
            success: log.success,
            datetime: log.attemptedAtUtc.toLocal(),
            payloadSizeKb: log.payloadSizeKb,
            payloadCount: log.payloadCount,
            error: log.error,
          ),
        )
        .take(limit)
        .toList(growable: false);
  }

  @override
  Stream<UploadLogList?> watchLatestUploadLog() async* {
    yield (await fetchRecentUploadLogs(limit: 1)).firstOrNull;
  }

  @override
  Future<UploadLog?> fetchUploadLogById(int id) async {
    return _deliveryLogsById[id];
  }

  @override
  Future<void> pruneUploadLogs(DateTime before) async {
    if (failLogPruning) throw StateError('upload log pruning failed');
    lastDeliveryLogPrunedBefore = before;
    _deliveryLogsById.removeWhere((_, log) => log.attemptedAtUtc.isBefore(before));
  }

  @override
  Future<void> deleteAllUploadLogs() async {
    _deliveryLogsById.clear();
  }

  @override
  Future<void> markUploadedBatch(List<int> ids) async {
    _successfulIds.addAll(ids);
    final idSet = ids.toSet();
    _rows.removeWhere((p) => idSet.contains(p.observation.id));
  }

  @override
  Future<void> pruneExpired(DateTime before) async {
    if (failPayloadPruning) throw StateError('payload pruning failed');
    lastPrunedBefore = before;
    _rows.removeWhere((p) => p.createdAtUtc.isBefore(before));
  }

  @override
  Future<int> pendingCount() async => _rows.length;

  @override
  Future<List<QueuedObservation>> fetchRecent({int daysBack = 7}) async => List.of(_rows);

  @override
  Future<void> reset() async {
    _rows.clear();
    _deliveryLogsById.clear();
    _successfulIds.clear();
    lastPrunedBefore = null;
    lastDeliveryLogPrunedBefore = null;
  }
}

class _ThrowingTransport implements TelemetryTransport {
  @override
  Future<TelemetryResponse> send({
    required String url,
    required String? bearerToken,
    required List<int> body,
    required String contentType,
  }) async {
    throw Exception('simulated network error');
  }
}

class _StubTransport implements TelemetryTransport {
  int callCount = 0;
  bool shouldFail = false;
  TelemetryErrorCode? errorCode;
  int? failOnCallNumber;
  TelemetryResponse successResponse = const TelemetryResponse(v: 1, ok: true, data: ServerData());
  final List<List<int>> receivedBodies = [];
  String? lastUrl;
  String? lastBearerToken;
  String? lastContentType;

  @override
  Future<TelemetryResponse> send({
    required String url,
    required String? bearerToken,
    required List<int> body,
    required String contentType,
  }) async {
    callCount++;
    receivedBodies.add(body);
    lastUrl = url;
    lastBearerToken = bearerToken;
    lastContentType = contentType;
    if (shouldFail || (failOnCallNumber != null && callCount == failOnCallNumber)) {
      return TelemetryResponse(v: 1, ok: false, errorCode: errorCode, error: 'transport_exception', data: null);
    }
    return successResponse;
  }
}

UploadWorker _worker(_StubQueue queue, TelemetryTransport transport, {UploadSession? config}) =>
    UploadWorker(queue: queue, transport: transport, sessionResolver: () async => config ?? _config());

Map<String, dynamic> _decodeBody(List<int> body) {
  return jsonDecode(utf8.decode(body)) as Map<String, dynamic>;
}

Observation _labeledObservation(String label, {int date = 20260101, int time = 0, Target target = Target.people}) =>
    _observation(
      date: date,
      time: time,
      target: target,
      areas: [
        const AreaActivity(areaId: 0, areaName: 'Global'),
        AreaActivity(areaId: 1, areaName: label),
      ],
    );

void main() {
  group('UploadWorker.splitByDate', () {
    final worker = _worker(_StubQueue(), _StubTransport());

    test('returns no groups for empty input', () {
      expect(worker.splitByDate([]), isEmpty);
    });

    test('sorts groups chronologically and preserves order within each group', () {
      final items = [
        _pending('later', payload: _observation(date: 20260103)),
        _pending('earlier-first', payload: _observation(date: 20260101, time: 5)),
        _pending('middle', payload: _observation(date: 20260102)),
        _pending('earlier-second', payload: _observation(date: 20260101)),
      ];

      final groups = worker.splitByDate(items);

      expect(groups.map((group) => group.map((item) => item.observation.id).toList()).toList(), [
        [items[1].observation.id, items[3].observation.id],
        [items[2].observation.id],
        [items[0].observation.id],
      ]);
    });
  });

  group('UploadWorker.deliverBatch', () {
    test('encodes and sends canonical JSON, then runs onSuccess', () async {
      final queue = _StubQueue();
      final transport = _StubTransport();
      final worker = _worker(queue, transport);
      final observations = [
        _observation(
          target: Target.people,
          date: 20260101,
          time: 100,
          areas: const [
            AreaActivity(
              areaId: 1,
              areaName: 'Entrée',
              passBy: 2,
              occupancySampleCount: 1,
              occupancySum: 1,
              occupancySumSquares: 1,
              occupancyMax: 1,
              occupancyLast: 1,
              dwellSumSeconds: 0,
              dwellSampleCount: 0,
              dwellMaxSeconds: 0,
              presenceSampleCount: 1,
              presenceSumSeconds: 5,
            ),
          ],
        ),
        _observation(target: Target.vehicle, date: 20260101, time: 105),
      ];
      var onSuccessCalled = false;

      final uploaded = await worker.deliverBatch(
        session: _config(),
        observations: observations,
        onSuccess: () async => onSuccessCalled = true,
      );

      expect(uploaded, isTrue);
      expect(transport.callCount, 1);
      expect(transport.lastUrl, 'https://example.com/api');
      expect(transport.lastBearerToken, 'tok_test');
      final body = transport.receivedBodies.single;
      final envelope = _decodeBody(body);
      expect(envelope['schema'], 2);
      expect(envelope['deviceId'], 'device-1');
      expect(envelope, isNot(contains('projectId')));
      expect(envelope, isNot(contains('assignId')));
      final expectedObservations = observations.map((observation) {
        return Map<String, dynamic>.from(observation.toJson())
          ..['areas'] = observation.areas.map((area) => area.toJson()).toList();
      }).toList();
      expect(envelope['observations'], expectedObservations);
      expect(envelope['observations'][0]['target'], 'people');
      expect(envelope['observations'][1]['target'], 'vehicle');
      expect(utf8.decode(body), contains('Entrée'));
      expect(transport.lastContentType, 'application/json');
      expect(onSuccessCalled, isTrue);
      expect(worker.isLastUploadSuccess, isTrue);
      final log = queue._deliveryLogsById.values.single;
      expect(log.payloadCount, observations.length);
      expect(log.payloadSizeKb, (body.length / 1024).round());
    });

    test('includes optional business IDs when configured', () async {
      const businessServer = DataServer.businessCustom(
        url: 'https://example.com/api',
        projectId: 'project-1',
        projectName: 'Project',
        assignedId: 'assign-1',
        assignedName: 'Device',
      );
      final transport = _StubTransport();
      final session = _config(dataServer: businessServer);
      final worker = _worker(_StubQueue(), transport);

      final uploaded = await worker.deliverBatch(session: session, observations: [_observation()]);

      expect(uploaded, isTrue);
      final envelope = _decodeBody(transport.receivedBodies.single);
      expect(envelope['projectId'], 'project-1');
      expect(envelope['assignId'], 'assign-1');
    });

    test('applies server overrides before marking queued observations uploaded', () async {
      final queue = _StubQueue()..seed(_pending('p1'));
      final transport = _StubTransport()
        ..successResponse = const TelemetryResponse(v: 1, ok: true, data: ServerData(detection: Target.vehicle));
      Target? appliedTarget;
      final worker = UploadWorker(
        queue: queue,
        transport: transport,
        sessionResolver: () async => _config(),
        responseWorker: ResponseWorker(
          onServerConfigOverride: ({detectionType, detectionParams, deliveryConfig}) async {
            expect(await queue.pendingCount(), 1);
            appliedTarget = detectionType;
          },
        ),
      );

      expect(await worker.run(), isTrue);
      expect(appliedTarget, Target.vehicle);
      expect(await queue.pendingCount(), 0);
    });

    test('does not run onSuccess and records the failure when transport rejects', () async {
      final queue = _StubQueue();
      final transport = _StubTransport()
        ..shouldFail = true
        ..errorCode = TelemetryErrorCode.connectionTimeout;
      final worker = _worker(queue, transport);
      var onSuccessCalled = false;

      final uploaded = await worker.deliverBatch(
        session: _config(),
        observations: [_observation()],
        onSuccess: () async => onSuccessCalled = true,
      );

      expect(uploaded, isFalse);
      expect(onSuccessCalled, isFalse);
      expect(worker.isLastUploadSuccess, isFalse);
      expect(worker.lastError, 'transport_exception');
      expect(queue._deliveryLogsById.values.single.success, isFalse);
      expect(queue._deliveryLogsById.values.single.error, 'connectionTimeout');
      expect(queue._deliveryLogsById.values.single.payloadCount, 1);
    });

    test('records failure state when the data server has no URL', () async {
      final queue = _StubQueue();
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      expect(await worker.deliverBatch(session: _config(), observations: [_observation()]), isTrue);

      final uploaded = await worker.deliverBatch(
        session: _config(dataServer: const DataServer.noDataServer()),
        observations: [_observation()],
      );

      expect(uploaded, isFalse);
      expect(transport.callCount, 1);
      expect(worker.lastUrl, isNull);
      expect(worker.isLastUploadSuccess, isFalse);
      expect(worker.lastErrorCode, TelemetryErrorCode.invalidUrl);
      expect(worker.lastError, 'No URL is configured for the data server');
      expect(worker.lastUploadTimeUtc, isNotNull);
      expect(queue._deliveryLogsById.values.where((log) => !log.success).single.payloadCount, 1);
      expect(
        queue._deliveryLogsById.values.where((log) => !log.success).single.error,
        'No URL is configured for the data server',
      );
    });
  });

  group('UploadWorker', () {
    test('run() leaves pending observations when the session is unavailable', () async {
      final queue = _StubQueue()..seed(_pending('p1'));
      final transport = _StubTransport();
      final worker = UploadWorker(queue: queue, transport: transport, sessionResolver: () async => null);

      final success = await worker.run();

      expect(success, isFalse);
      expect(transport.callCount, 0);
      expect(queue.fetchLimits, isEmpty);
      expect(queue._deliveryLogsById, isEmpty);
      expect(await queue.pendingCount(), 1);
    });

    test('run() calls pruneExpired with the configured payload retention cutoff', () async {
      final queue = _StubQueue();
      final before = DateTime.now().toUtc();
      final worker = _worker(queue, _StubTransport(), config: _config());

      final success = await worker.run();

      expect(success, isTrue);
      expect(queue.lastPrunedBefore, isNotNull);
      final expectedCutoff = DateTime.now().toUtc().subtract(const Duration(days: 7));
      expect(queue.lastPrunedBefore!.difference(expectedCutoff).abs(), lessThan(const Duration(seconds: 5)));
      expect(queue.lastPrunedBefore!.isAfter(before), isFalse);
    });

    test('run() calls pruneUploadLogs with the configured delivery-log retention cutoff', () async {
      final queue = _StubQueue();
      final worker = _worker(queue, _StubTransport(), config: _config());

      final success = await worker.run();

      expect(success, isTrue);
      expect(queue.lastDeliveryLogPrunedBefore, isNotNull);
      final expectedCutoff = DateTime.now().toUtc().subtract(const Duration(days: 7));
      expect(queue.lastDeliveryLogPrunedBefore!.difference(expectedCutoff).abs(), lessThan(const Duration(seconds: 5)));
    });

    test('run() removes expired items before delivery', () async {
      final queue = _StubQueue();
      queue.seed(_pending('expired', createdAt: DateTime.now().toUtc().subtract(const Duration(days: 10))));
      final transport = _StubTransport();
      final worker = _worker(queue, transport, config: _config());

      final success = await worker.run();

      expect(success, isTrue);
      expect(await queue.pendingCount(), 0);
      expect(transport.callCount, 0);
    });

    for (final failPayloadPruning in [true, false]) {
      final failure = failPayloadPruning ? 'payload pruning failed' : 'upload log pruning failed';
      test('run() records a database error after $failure', () async {
        final queue = _StubQueue()
          ..seed(_pending('p1'))
          ..failPayloadPruning = failPayloadPruning
          ..failLogPruning = !failPayloadPruning;
        final transport = _StubTransport();
        final worker = _worker(queue, transport);

        expect(await worker.run(), isFalse);

        expect(transport.callCount, 0);
        expect(queue.fetchLimits, isEmpty);
        expect(await queue.pendingCount(), 1);
        expect(worker.isLastUploadSuccess, isFalse);
        expect(worker.lastErrorCode, TelemetryErrorCode.databaseError);
        expect(worker.lastError, contains(failure));
        final log = queue._deliveryLogsById.values.single;
        expect(log.success, isFalse);
        expect(log.payloadCount, 0);
        expect(log.payloadSizeKb, 0);
        expect(log.error, worker.lastError);
      });
    }

    test('run() drains the queue even when writing an upload log fails', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1', payload: _observation(date: 20260101)))
        ..seed(_pending('p2', payload: _observation(date: 20260102)))
        ..failLogWrite = true;
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      expect(await worker.run(), isTrue);

      expect(transport.callCount, 2);
      expect(await queue.pendingCount(), 0);
      expect(worker.isLastUploadSuccess, isTrue);
      expect(worker.lastErrorCode, isNull);
      expect(queue._deliveryLogsById, isEmpty);
    });

    test('run() delivers a single ready payload and removes it', () async {
      final queue = _StubQueue()..seed(_pending('p1'));
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isTrue);
      expect(transport.callCount, 1);
      expect(await queue.pendingCount(), 0);
    });

    test('run() uploads ready observations and empties the queue', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1'))
        ..seed(_pending('p2'))
        ..seed(_pending('p3'));
      final transport = _StubTransport();
      final worker = _worker(queue, transport, config: _config());

      final success = await worker.run();

      expect(success, isTrue);
      expect(transport.callCount, 1);
      expect(await queue.pendingCount(), 0);
    });

    test('run() fetches another page after reaching the maximum queue batch size', () async {
      final queue = _StubQueue();
      const slotsPerDay = 24 * 12;
      for (var index = 0; index <= kMaxBatchSize; index++) {
        final minuteOfDay = index % slotsPerDay * 5;
        await queue.add(
          _observation(date: 20260101 + index ~/ slotsPerDay, time: minuteOfDay ~/ 60 * 100 + minuteOfDay % 60),
        );
      }
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      expect(await worker.run(), isTrue);

      expect(queue.fetchLimits, [kMaxBatchSize, kMaxBatchSize, kMaxBatchSize]);
      expect(await queue.pendingCount(), 0);
      expect(transport.receivedBodies.map((body) => (_decodeBody(body)['observations'] as List).length), [
        slotsPerDay,
        slotsPerDay,
        slotsPerDay,
        kMaxBatchSize % slotsPerDay,
        1,
      ]);
    });

    test('run() keeps failed payload pending on wrapped error response', () async {
      final queue = _StubQueue()..seed(_pending('p1'));
      final transport = _StubTransport()..shouldFail = true;
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isFalse);
      expect(await queue.pendingCount(), 1);
    });

    test('run() retries the failed group on the next run without resending the successful group', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1', payload: _observation(date: 20260101)))
        ..seed(_pending('p2', payload: _observation(date: 20260102)))
        ..seed(_pending('p3', payload: _observation(date: 20260103)));
      final transport = _StubTransport()
        ..failOnCallNumber = 2
        ..errorCode = TelemetryErrorCode.connectionTimeout;
      var sessionResolutions = 0;
      final worker = UploadWorker(
        queue: queue,
        transport: transport,
        sessionResolver: () async {
          sessionResolutions++;
          return _config();
        },
      );

      expect(await worker.run(), isFalse);
      expect(transport.callCount, 2);
      expect((await queue.fetchRecent()).map((item) => item.observation.day), [2, 3]);
      expect(worker.lastErrorCode, TelemetryErrorCode.connectionTimeout);

      expect(await worker.run(), isTrue);
      expect(sessionResolutions, 2);
      expect(await queue.pendingCount(), 0);
      expect(transport.receivedBodies.map((body) => _decodeBody(body)['observations'][0]['day']), [1, 2, 2, 3]);
      expect(worker.lastErrorCode, isNull);
      expect(worker.lastError, isNull);
    });

    test('run() groups payloads by business date and sends each date group separately', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1', payload: _observation(date: 20260101)))
        ..seed(_pending('p2', payload: _observation(date: 20260101, time: 1)))
        ..seed(_pending('p3', payload: _observation(date: 20260102)))
        ..seed(_pending('p4', payload: _observation(date: 20260103)));
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isTrue);
      expect(transport.callCount, 3);
      expect(await queue.pendingCount(), 0);
    });

    test('run() orders date groups chronologically and preserves order within each date', () async {
      final queue = _StubQueue()
        ..seed(_pending('p3', payload: _observation(date: 20260103, time: 300)))
        ..seed(_pending('p1a', payload: _observation(date: 20260101, time: 105)))
        ..seed(_pending('p2', payload: _observation(date: 20260102, time: 200)))
        ..seed(_pending('p1b', payload: _observation(date: 20260101, time: 100)));
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isTrue);
      expect(transport.callCount, 3);
      final requestObservations = transport.receivedBodies
          .map((body) => _decodeBody(body)['observations'] as List)
          .toList();
      expect(
        requestObservations.map((group) {
          final observation = group.first as Map<String, dynamic>;
          return observation['year'] * 10000 + observation['month'] * 100 + observation['day'];
        }).toList(),
        [20260101, 20260102, 20260103],
      );
      expect(
        requestObservations
            .map(
              (group) => group.map((observation) {
                final fields = observation as Map<String, dynamic>;
                return fields['hour'] * 100 + fields['minute'];
              }).toList(),
            )
            .toList(),
        [
          [105, 100],
          [200],
          [300],
        ],
      );
      expect(await queue.pendingCount(), 0);
    });

    test('run() keeps all payloads pending when first date group fails', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1', payload: _observation(date: 20260101)))
        ..seed(_pending('p2', payload: _observation(date: 20260102)));
      final transport = _StubTransport()..failOnCallNumber = 1;
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isFalse);
      expect(transport.callCount, 1);
      expect(await queue.pendingCount(), 2);
    });

    test('run() handles multiple payloads with same date in one batch', () async {
      final queue = _StubQueue()
        ..seed(_pending('p1', payload: _observation(date: 20260101)))
        ..seed(_pending('p2', payload: _observation(date: 20260101, time: 1)))
        ..seed(_pending('p3', payload: _observation(date: 20260101, time: 2)));
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      final success = await worker.run();

      expect(success, isTrue);
      expect(transport.callCount, 1);
      expect(await queue.pendingCount(), 0);
    });

    test('sendObservationDirect() groups dates chronologically and preserves observation order', () async {
      final transport = _StubTransport();
      final queue = _StubQueue()..seed(_pending('p1'));
      final worker = _worker(queue, transport, config: _config());
      final observations = [
        _observation(target: Target.vehicle, date: 20260102, time: 200),
        _observation(target: Target.vehicle, date: 20260101, time: 105),
        _observation(target: Target.people, date: 20260101, time: 100),
      ];

      final success = await worker.sendObservationDirect(observations);

      expect(success, isTrue);
      expect(transport.callCount, 2);
      final sentGroups = transport.receivedBodies.map((body) => _decodeBody(body)['observations'] as List).toList();
      expect(sentGroups.map((group) => (group.first as Map<String, dynamic>)['day']).toList(), [1, 2]);
      expect(sentGroups.first.map((observation) => (observation as Map<String, dynamic>)['target']).toList(), [
        'vehicle',
        'people',
      ]);
      expect(await queue.pendingCount(), 1);
      expect(queue.fetchLimits, isEmpty);
      expect(queue.lastPrunedBefore, isNull);
    });

    test('sendObservationDirect() respects the maximum batch size', () async {
      final transport = _StubTransport();
      final worker = _worker(_StubQueue(), transport, config: _config());
      final observations = List.generate(kMaxBatchSize + 1, (_) => _observation());

      final success = await worker.sendObservationDirect(observations);

      expect(success, isTrue);
      expect(transport.callCount, 2);
      expect(transport.receivedBodies.map((body) => (_decodeBody(body)['observations'] as List).length), [
        kMaxBatchSize,
        1,
      ]);
      expect(worker.isLastUploadSuccess, isTrue);
    });

    test('sendObservationDirect() stops at first failure and returns false', () async {
      final transport = _StubTransport()..shouldFail = true;
      final worker = _worker(_StubQueue(), transport, config: _config());

      final success = await worker.sendObservationDirect([_observation(), _observation(date: 20260102)]);

      expect(success, isFalse);
      expect(transport.callCount, 1);
      expect(worker.isLastUploadSuccess, isFalse);
      expect(worker.lastError, 'transport_exception');
      expect(worker.lastUrl, transport.lastUrl);
    });

    test('sendObservationDirect() skips session resolution and delivery for an empty selection', () async {
      final queue = _StubQueue()..seed(_pending('p1'));
      final transport = _StubTransport();
      final worker = UploadWorker(
        queue: queue,
        transport: transport,
        sessionResolver: () async => fail('An empty selection does not need a session'),
      );

      expect(await worker.sendObservationDirect([]), isTrue);

      expect(transport.callCount, 0);
      expect(queue.fetchLimits, isEmpty);
      expect(queue._deliveryLogsById, isEmpty);
      expect(await queue.pendingCount(), 1);
      expect(worker.isLastUploadSuccess, isNull);
    });

    test('sendObservationDirect() returns false with failure state when backend is missing', () async {
      final queue = _StubQueue();
      final transport = _StubTransport();
      final worker = UploadWorker(queue: queue, transport: transport, sessionResolver: () async => null)
        ..lastErrorCode = TelemetryErrorCode.connectionRefused
        ..lastUrl = 'https://old.example/observations';

      final success = await worker.sendObservationDirect([_observation()]);

      expect(success, isFalse);
      expect(transport.callCount, 0);
      expect(worker.isLastUploadSuccess, isFalse);
      expect(worker.lastError, 'No backend is configured');
      expect(worker.lastErrorCode, isNull);
      expect(worker.lastUrl, isNull);
      expect(await queue.pendingCount(), 0);
    });

    group('status attributes', () {
      test('all fields are null before any run', () async {
        final worker = _worker(_StubQueue(), _StubTransport());

        expect(worker.lastUploadTimeUtc, isNull);
        expect(worker.isLastUploadSuccess, isNull);
        expect(worker.lastError, isNull);
      });

      test('session unavailable sets failure status fields', () async {
        final worker = UploadWorker(
          queue: _StubQueue()..seed(_pending('p1')),
          transport: _StubTransport(),
          sessionResolver: () async => null,
        );

        await worker.run();

        expect(worker.lastUploadTimeUtc, isNull);
        expect(worker.isLastUploadSuccess, isFalse);
        expect(worker.lastError!.isNotEmpty, true);
      });

      test('successful delivery sets isLastUploadSuccess=true and clears error fields', () async {
        final queue = _StubQueue()..seed(_pending('p1'));
        final before = DateTime.now().toUtc();
        final worker = _worker(queue, _StubTransport());

        await worker.run();

        expect(worker.isLastUploadSuccess, isTrue);
        expect(worker.lastUploadTimeUtc, isNotNull);
        expect(worker.lastUploadTimeUtc!.isAfter(before), isTrue);
        expect(worker.lastError, isNull);
        expect(queue._deliveryLogsById.length, 1);
        expect(queue._deliveryLogsById.values.single.success, isTrue);
        expect(queue._deliveryLogsById.values.single.error, isNull);
      });

      test('server rejection sets isLastUploadSuccess=false', () async {
        final queue = _StubQueue()..seed(_pending('p1'));
        final before = DateTime.now().toUtc();
        final worker = _worker(queue, _StubTransport()..shouldFail = true);

        await worker.run();

        expect(worker.isLastUploadSuccess, isFalse);
        expect(worker.lastUploadTimeUtc, isNotNull);
        expect(worker.lastUploadTimeUtc!.isAfter(before), isTrue);
        expect(worker.lastError, isNotEmpty);
        expect(queue._deliveryLogsById.length, 1);
        expect(queue._deliveryLogsById.values.single.success, isFalse);
      });

      test('transport exception records unknownError and fails the run', () async {
        final queue = _StubQueue()..seed(_pending('p1'));
        final worker = _worker(queue, _ThrowingTransport());

        await worker.run();

        expect(worker.isLastUploadSuccess, isFalse);
        expect(worker.lastError!.isNotEmpty, true);
        expect(worker.lastErrorCode, TelemetryErrorCode.unknownError);
      });
    });
  });

  group('custom server byte limit', () {
    test('manual resend counts exact UTF-8 bytes, JSON escapes and business metadata', () async {
      const server = DataServer.businessCustom(
        url: 'https://example.com/api',
        projectId: '店"\\',
        projectName: 'Sample',
        assignedId: '観測',
        assignedName: 'Counter',
      );
      const label = '入口🚶"\n';
      final queue = _StubQueue();
      final transport = _StubTransport();
      final worker = _worker(queue, transport, config: _config(dataServer: server));
      final first = _labeledObservation(label);
      final second = _labeledObservation(label, time: 5, target: Target.vehicle);
      await queue.add(first);
      await queue.add(second);

      expect(await worker.sendObservationDirect([first, second]), isTrue);
      final padding = kCustomUploadMaxBytes - transport.receivedBodies.single.length;
      final exact = _labeledObservation(label + 'x' * padding, time: 5, target: Target.vehicle);
      expect(await worker.sendObservationDirect([first, exact]), isTrue);
      expect(transport.receivedBodies.last.length, kCustomUploadMaxBytes);
      expect(_decodeBody(transport.receivedBodies.last)['projectId'], getProjectIdFromDataServer(server));
      expect(_decodeBody(transport.receivedBodies.last)['assignId'], getAssignedIdFromDataServer(server));

      final over = _labeledObservation(label + 'x' * (padding + 1), time: 5, target: Target.vehicle);
      expect(await worker.sendObservationDirect([first, over]), isTrue);
      final split = transport.receivedBodies.skip(2).toList();
      expect(split, hasLength(2));
      expect(split.every((body) => body.length <= kCustomUploadMaxBytes), isTrue);
      expect(split.expand((body) => _decodeBody(body)['observations'] as List), jsonDecode(jsonEncode([first, over])));
      expect(await queue.pendingCount(), 2);
      expect(queue._successfulIds, isEmpty);
    });

    test('acknowledges only the successful chunk and retries the failed chunk before later dates', () async {
      final label = '界' * (kCustomUploadMaxBytes ~/ 6);
      final first = _labeledObservation(label);
      final second = _labeledObservation(label, time: 5, target: Target.vehicle);
      final later = _observation(date: 20260102);
      final queue = _StubQueue();
      for (final row in [first, second, later]) {
        await queue.add(row);
      }
      final transport = _StubTransport()
        ..failOnCallNumber = 2
        ..errorCode = TelemetryErrorCode.connectionTimeout;
      final worker = _worker(queue, transport);

      expect(await worker.run(), isFalse);
      expect(queue._successfulIds, {first.id});
      expect((await queue.fetchRecent()).map((item) => item.observation), [second, later]);
      expect(transport.callCount, 2);
      expect(worker.lastErrorCode, TelemetryErrorCode.connectionTimeout);

      expect(await worker.run(), isTrue);
      expect(queue._successfulIds, {first.id, second.id, later.id});
      expect(await queue.pendingCount(), 0);
      expect(transport.receivedBodies.every((body) => body.length <= kCustomUploadMaxBytes), isTrue);
      expect(
        transport.receivedBodies.map((body) => (_decodeBody(body)['observations'] as List).single),
        jsonDecode(jsonEncode([first, second, second, later])),
      );
    });

    test('reports an oversized singleton after the accepted prefix and leaves later rows pending', () async {
      final prior = _observation();
      final oversized = _labeledObservation('界' * (kCustomUploadMaxBytes ~/ 3), time: 5);
      final later = _observation(date: 20260102);
      final queue = _StubQueue();
      for (final row in [prior, oversized, later]) {
        await queue.add(row);
      }
      final transport = _StubTransport();
      final worker = _worker(queue, transport);

      expect(await worker.run(), isFalse);
      expect(transport.callCount, 1);
      expect(queue._successfulIds, {prior.id});
      expect((await queue.fetchRecent()).map((item) => item.observation), [oversized, later]);
      expect(worker.lastError, kUploadTooLargeError);
      final logs = await queue.fetchRecentUploadLogs();
      expect(logs.singleWhere((log) => !log.success).error, kUploadTooLargeError);

      expect(await worker.sendObservationDirect([oversized, later]), isFalse);
      expect(transport.callCount, 1);
      expect(queue._successfulIds, {prior.id});
      expect(await queue.pendingCount(), 2);
      expect(worker.lastError, kUploadTooLargeError);
    });

    test('keeps the existing hosted request policy', () async {
      final observation = _labeledObservation('x' * kCustomUploadMaxBytes);
      final transport = _StubTransport();
      final worker = _worker(
        _StubQueue(),
        transport,
        config: _config(dataServer: const DataServer.personalPiyuo(url: 'https://example.com/api')),
      );

      expect(await worker.sendObservationDirect([observation]), isTrue);
      expect(transport.receivedBodies.single.length, greaterThan(kCustomUploadMaxBytes));
    });
  });

  group('UploadWorker.recordUploadOutcome', () {
    test('retries share a UTC hour and outcome bucket', () async {
      final queue = _StubQueue();
      final worker = _worker(queue, _StubTransport());
      final firstAttempt = DateTime.utc(2026, 1, 1, 10, 5);
      final retry = DateTime.utc(2026, 1, 1, 10, 55);
      final nextHour = DateTime.utc(2026, 1, 1, 11);

      await worker.recordUploadOutcome(attemptedAt: firstAttempt, success: false, payloadSizeKb: 1, payloadCount: 1);
      await worker.recordUploadOutcome(attemptedAt: retry, success: false, payloadSizeKb: 2, payloadCount: 2);
      await worker.recordUploadOutcome(attemptedAt: retry, success: true, payloadSizeKb: 2, payloadCount: 2);
      await worker.recordUploadOutcome(attemptedAt: nextHour, success: false, payloadSizeKb: 3, payloadCount: 3);

      final logs = queue._deliveryLogsById.values;
      expect(logs.map((log) => log.attemptedAtUtc), [retry, retry, nextHour]);
      expect(logs.map((log) => log.success), [false, true, false]);
      expect(logs.map((log) => log.retryCount), [1, 0, 0]);
      expect(logs.map((log) => log.payloadCount), [2, 2, 3]);
      expect(worker.lastUploadTimeUtc, nextHour);
    });
  });
}
