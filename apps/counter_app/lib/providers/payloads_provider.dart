// TOC:
// - payloadsProvider: recently retained payloads
// - latestUploadLogProvider: most recent upload attempt

import 'dart:async';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:flutter_riverpod/flutter_riverpod.dart';

final latestUploadLogProvider = StreamProvider.autoDispose<core_domain.UploadLogList?>(
  (ref) => ref.watch(core_domain.telemetryQueueProvider).watchLatestUploadLog(),
);

final payloadsProvider = StreamProvider.autoDispose<List<core_domain.QueuedObservation>>((ref) async* {
  final repository = ref.read(core_domain.telemetryQueueProvider);

  Future<List<core_domain.QueuedObservation>> safeFetch() async {
    return await repository.fetchRecent(daysBack: 7);
  }

  yield await safeFetch();
  await for (final _ in Stream.periodic(const Duration(minutes: 3))) {
    yield await safeFetch();
  }
});
