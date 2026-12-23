import 'dart:convert';
import 'dart:math' as math;

import 'package:core_domain/core_domain.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;

const int kPayloadRetentionDays = 7;
const int kMaxBatchSize = 1008;
const int kSchemaVersion = 2;

class UploadWorker {
  UploadWorker({
    required this.queue,
    required this.transport,
    this.responseWorker = const ResponseWorker(),
    required this._sessionResolver,
  });

  final TelemetryQueue queue;
  final TelemetryTransport transport;
  final ResponseWorker responseWorker;
  final Future<UploadSession?> Function() _sessionResolver;

  DateTime? lastUploadTimeUtc;

  /// Null until the worker records an outcome.
  bool? isLastUploadSuccess;

  TelemetryErrorCode? lastErrorCode;
  String? lastError;
  String? lastUrl;

  /// Groups [items] by integer business date, preserving order within each group.
  /// Returns groups in chronological order so earlier dates are uploaded first.
  List<List<QueuedObservation>> splitByDate(List<QueuedObservation> items) {
    return _groupByDate(items, (item) => item.observation.dateKey);
  }

  List<List<T>> _groupByDate<T>(List<T> items, int Function(T item) dateKeyOf) {
    final Map<int, List<T>> grouped = {};
    for (final item in items) {
      final date = dateKeyOf(item);
      (grouped[date] ??= []).add(item);
    }
    final dates = grouped.keys.toList()..sort();
    return dates.map((date) => grouped[date]!).toList(growable: false);
  }

  /// Drains the queue in batches until empty or until a transport error occurs.
  ///
  /// Returns `true` when the run completes without upload issues.
  ///
  /// Returns `false` when no backend is configured or when any batch fails.
  Future<bool> run() async {
    try {
      final nowUtc = DateTime.now().toUtc();
      await queue.pruneExpired(nowUtc.subtract(Duration(days: kPayloadRetentionDays)));
      await queue.pruneUploadLogs(nowUtc.subtract(Duration(days: kPayloadRetentionDays)));
    } catch (error) {
      await recordUploadOutcome(
        success: false,
        attemptedAt: DateTime.now().toUtc(),
        payloadSizeKb: 0,
        payloadCount: 0,
        errorCode: TelemetryErrorCode.databaseError,
        error: '$error',
      );
      appkit.logDebug('[UploadWorker] pruneExpired failed: $error');
      return false;
    }

    try {
      return await _run();
    } catch (error) {
      await recordUploadOutcome(
        success: false,
        attemptedAt: DateTime.now().toUtc(),
        payloadSizeKb: 0,
        payloadCount: 0,
        errorCode: TelemetryErrorCode.unknownError,
        error: '$error',
      );
      appkit.logDebug('[UploadWorker] run failed: $error');
      return false;
    }
  }

  Future<bool> _run() async {
    final session = await _sessionResolver();
    if (session == null) {
      isLastUploadSuccess = false;
      lastError = 'No backend is configured';
      return false;
    }

    while (true) {
      final batch = await queue.fetchReady(limit: kMaxBatchSize);
      if (batch.isEmpty) break;

      // The server accepts only one business date per request.
      final dateGroups = splitByDate(batch);
      for (final group in dateGroups) {
        appkit.logInfo(
          '[UploadWorker] uploading ${group.length} observation(s) for ${group.first.observation.businessDate}',
        );
        lastError = null;
        lastErrorCode = null;
        lastUrl = null;
        final uploaded = await deliverBatch(
          session: session,
          observations: group.map((p) => p.observation).toList(growable: false),
          onSuccess: () async {
            await queue.markUploadedBatch(group.map((item) => item.observation.id).toList(growable: false));
          },
        );
        if (!uploaded) {
          return false;
        }
      }
    }
    return true;
  }

  /// Resends selected [observations] from history without modifying the upload queue.
  Future<bool> sendObservationDirect(List<Observation> observations) async {
    if (observations.isEmpty) return true;

    lastUrl = null;
    final session = await _sessionResolver();
    if (session == null) {
      isLastUploadSuccess = false;
      lastError = 'No backend is configured';
      lastErrorCode = null;
      return false;
    }

    final dateGroups = _groupByDate(observations, (observation) => observation.dateKey);
    for (final group in dateGroups) {
      for (var cursor = 0; cursor < group.length; cursor += kMaxBatchSize) {
        final end = math.min(cursor + kMaxBatchSize, group.length);
        final chunk = group.sublist(cursor, end);
        final uploaded = await deliverBatch(session: session, observations: chunk);
        if (!uploaded) return false;
      }
    }

    return true;
  }

  Future<bool> deliverBatch({
    required UploadSession session,
    required List<Observation> observations,
    Future<void> Function()? onSuccess,
  }) async {
    lastUrl = getUrlFromDataServer(session.dataServer);
    if (lastUrl == null) {
      const error = 'No URL is configured for the data server';
      appkit.logWarning('[UploadWorker] $error: ${session.dataServer}');
      await recordUploadOutcome(
        success: false,
        attemptedAt: DateTime.now().toUtc(),
        payloadSizeKb: 0,
        payloadCount: observations.length,
        errorCode: TelemetryErrorCode.invalidUrl,
        error: error,
      );
      return false;
    }
    final body = _encodeBatch(observations, session);
    final sizeKb = (body.length / 1024).round();
    final response = await transport.send(
      url: lastUrl!,
      bearerToken: session.bearerToken,
      body: body,
      contentType: 'application/json',
    );
    if (!response.ok) {
      await recordUploadOutcome(
        success: false,
        attemptedAt: DateTime.now().toUtc(),
        payloadSizeKb: sizeKb,
        payloadCount: observations.length,
        errorCode: response.errorCode,
        error: response.error,
      );
      return false;
    }
    await responseWorker.process(response);

    if (onSuccess != null) await onSuccess();
    await recordUploadOutcome(
      success: true,
      attemptedAt: DateTime.now().toUtc(),
      payloadSizeKb: sizeKb,
      payloadCount: observations.length,
    );
    appkit.logInfo('[Telemetry] Uploaded batch of ${observations.length} payload(s), $sizeKb KB');
    return true;
  }

  List<int> _encodeBatch(List<Observation> observations, UploadSession session) {
    final json = {
      'schema': kSchemaVersion,
      'deviceId': session.deviceId,
      'projectId': ?getProjectIdFromDataServer(session.dataServer),
      'assignId': ?getAssignedIdFromDataServer(session.dataServer),
      'observations': observations.map((observation) => observation.toJson()).toList(growable: false),
    };
    return JsonUtf8Encoder().convert(json);
  }

  Future<void> recordUploadOutcome({
    required DateTime attemptedAt,
    required bool success,
    required int payloadSizeKb,
    required int payloadCount,
    TelemetryErrorCode? errorCode,
    String? error,
  }) async {
    lastUploadTimeUtc = attemptedAt;
    isLastUploadSuccess = success;
    lastErrorCode = errorCode;
    lastError = error;

    int retryCount = 0;
    final id = UploadLog.generateIdFromUtcTime(attemptedAt, success: success);
    final latestLogForHour = await queue.fetchUploadLogById(id);
    if (latestLogForHour != null) {
      retryCount = latestLogForHour.retryCount + 1;
    }

    // Store the specific code when the transport supplies only a generic reason.
    final loggedError = switch (error?.trim()) {
      null || '' || 'http_non_success' || 'transport_exception' => errorCode?.name ?? error,
      _ => error,
    };
    try {
      await queue.appendUploadLog(
        UploadLog(
          id: id,
          attemptedAtUtc: attemptedAt,
          success: success,
          payloadSizeKb: payloadSizeKb,
          payloadCount: payloadCount,
          retryCount: retryCount,
          error: loggedError,
        ),
      );
    } catch (error) {
      // A history write failure does not change the delivery outcome.
      appkit.logWarning('[UploadWorker] appendUploadLog failed: $error');
    }
  }
}
