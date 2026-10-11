import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vision/flutter_vision.dart' as vision;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:universal_platform/universal_platform.dart';

import 'area_tracker.dart';
import 'frame_gap_tracker.dart';
import 'interest_area_notifier.dart';
import 'observation_aggregator.dart';
import 'observation_scheduler.dart';

part 'observation_notifier.g.dart';

/// Maximum frame gap tolerated before an open visit is discarded.
/// Tune this to match the tracking engine's track-ID persistence.
const Duration _maxVisitContinuityGap = Duration(seconds: 5);
const Duration _observationEstimateResetAfter = Duration(minutes: 5);

@Riverpod(keepAlive: true)
class ObservationNotifier extends _$ObservationNotifier implements core_domain.ObservationService {
  ObservationNotifier({
    this._nowProvider,
    this._monotonicNowProvider,
    int stagnantThresholdSeconds = 0,
    int disappearThresholdSeconds = 0,
  }) : _stagnantThreshold = Duration(seconds: stagnantThresholdSeconds),
       _disappearThreshold = Duration(seconds: disappearThresholdSeconds),
       _globalTracker = AreaTracker.global(
         stagnantThreshold: Duration(seconds: stagnantThresholdSeconds),
         disappearThreshold: Duration(seconds: disappearThresholdSeconds),
       ) {
    assert(stagnantThresholdSeconds >= 0, 'stagnantThresholdSeconds must be non-negative');
    assert(disappearThresholdSeconds >= 0, 'disappearThresholdSeconds must be non-negative');
  }

  // Cached provider values used in processFrame to avoid per-frame lookups.
  List<core_domain.InterestArea> _activeAreasCache = const [];
  ProviderSubscription<core_domain.InterestAreaState>? _interestAreaSubscription;

  final DateTime Function()? _nowProvider;
  final Duration Function()? _monotonicNowProvider;

  /// Minimum continuous in-area duration, in seconds, before a track
  /// contributes to the `stagnant` count in observation. Absences shorter
  /// than the disappear threshold do not restart the clock.
  Duration _stagnantThreshold;

  /// Minimum continuous absence duration, in seconds, before a previously
  /// in-area track contributes to `disappear` in observation.
  Duration _disappearThreshold;
  core_domain.Target _target = core_domain.Target.people;

  // ignore: strict_top_level_inference, prefer_typing_uninitialized_variables
  var _keepAliveLink; // KeepAliveLink — not exported from flutter_riverpod barrel

  late final ObservationScheduler _scheduler;
  final FrameGapTracker _frameGapTracker = FrameGapTracker();
  DateTime? _lastActualFrameAtUtc;
  final AreaTracker _globalTracker;
  final Map<int, AreaTracker> _areaTrackers = {};

  late ObservationAggregator _currentAggregator;

  final StreamController<core_domain.Observation> _fiveMinuteObservationController = StreamController.broadcast();

  @override
  Stream<core_domain.Observation> get fiveMinuteObservations => _fiveMinuteObservationController.stream;

  DateTime? _lastStateEmittedAtUtc;

  bool _isPaused = false;
  bool _targetResetAwaitingFrame = false;
  bool _targetResetRequiresStartupCoverage = false;
  bool _forceNextFrameBroadcast = false;
  DateTime? _pausedAtUtc;
  Duration? _pausedAtMonotonic;

  bool _isDisposed = false;

  /// Periodic timer used to advance missing coverage while the source is stalled.
  Timer? _sourceIssueTimer;

  @override
  core_domain.ObservationState build() {
    _target = ref.read(core_domain.appProvider).asData?.value.target ?? core_domain.Target.people;
    _currentAggregator = _buildDefaultAggregator();
    _scheduler = _createScheduler();

    ref.onDispose(() {
      _isDisposed = true;
      stop();
      _fiveMinuteObservationController.close();
      _interestAreaSubscription?.close();
      _interestAreaSubscription = null;
    });

    _activeAreasCache = ref.read(interestAreaProvider).areas;
    _interestAreaSubscription ??= ref.container.listen<core_domain.InterestAreaState>(interestAreaProvider, (_, next) {
      if (!_areasHaveChanged(next.areas)) return;
      _activeAreasCache = next.areas;
      onAreasChanged(next.areas);
    }, fireImmediately: true);
    return core_domain.ObservationState(liveObservation: _snapshotCurrentWindow());
  }

  ObservationScheduler _createScheduler() => ObservationScheduler(
    nowProvider: _nowProvider,
    monotonicNowProvider: _monotonicNowProvider,
    onClockJump: (_) {
      _closeOpenVisits();
      _lastActualFrameAtUtc = null;
    },
    onWindowStart: (startBusiness, missingDuration) {
      final startupMissing = (_nowProvider?.call() ?? DateTime.now()).toUtc().difference(startBusiness.toUtc());
      final initialMissing = _targetResetRequiresStartupCoverage
          ? startupMissing.isNegative
                ? Duration.zero
                : startupMissing > core_domain.kWindowDuration
                ? core_domain.kWindowDuration
                : startupMissing
          : missingDuration;
      _targetResetRequiresStartupCoverage = false;
      _currentAggregator = ObservationAggregator(
        areaNameResolver: areaNameResolver,
        startBusiness: startBusiness,
        missingDuration: initialMissing,
        target: _target,
      );

      _currentAggregator.ensureStateSample(core_domain.kGlobalAreaId);
      for (final areaId in _areaTrackers.keys) {
        _currentAggregator.ensureStateSample(areaId);
      }
      _frameGapTracker.advanceTo(startBusiness.toUtc().add(initialMissing));
    },
    onWindowEnd: (_) {
      _accountFrameTailAtWindowBoundary();

      final completedObservation = _currentAggregator.snapshot();
      _currentAggregator = _buildDefaultAggregator();
      state = state.copyWith(liveObservation: _snapshotCurrentWindow());
      _fiveMinuteObservationController.add(completedObservation);

      appkit.logDebug('[ObservationNotifier] window end: ${completedObservation.toJson()}');
    },
  );

  String areaNameResolver(int areaId) {
    if (areaId == core_domain.kGlobalAreaId) return 'Global';
    final area = _activeAreasCache.firstWhereOrNull((a) => a.id == areaId);
    return area?.name ?? '';
  }

  @override
  void start() {
    if (_scheduler.isRunning) return;

    // Fresh session: stop() leaves trackers and the last window in place.
    _areaTrackers.clear();
    _globalTracker.reset();
    _frameGapTracker.reset();
    _lastActualFrameAtUtc = null;
    _isPaused = false;
    _forceNextFrameBroadcast = false;
    _pausedAtUtc = null;
    _pausedAtMonotonic = null;
    _currentAggregator = _buildDefaultAggregator();
    _lastStateEmittedAtUtc = null;
    state = state.copyWith(
      liveObservation: _snapshotCurrentWindow(),
      status: core_domain.ObservationStatus.started,
      observationStartUtc: _nowProvider?.call().toUtc() ?? DateTime.now().toUtc(),
    );

    _keepAliveLink = ref.keepAlive();
    _scheduler.start();
  }

  /// Stops the scheduler and discards the open window. Only windows that
  /// closed at a boundary are emitted, so consumers never see a partial one.
  @override
  void stop() {
    if (_targetResetAwaitingFrame) _targetResetRequiresStartupCoverage = true;
    _stopSourceIssueTimer();
    _isPaused = false;
    _forceNextFrameBroadcast = false;
    _pausedAtUtc = null;
    _pausedAtMonotonic = null;
    if (_scheduler.isRunning) _scheduler.stop();
    if (!_isDisposed) {
      state = state.copyWith(
        liveObservation: _snapshotCurrentWindow(),
        status: core_domain.ObservationStatus.stopped,
        observationStartUtc: null,
      );
    }
    _keepAliveLink?.close();
    _keepAliveLink = null;
  }

  @override
  void setThresholdSeconds({int? stagnantThresholdSeconds, int? disappearThresholdSeconds}) {
    if (stagnantThresholdSeconds != null && stagnantThresholdSeconds < 0) {
      throw ArgumentError.value(stagnantThresholdSeconds, 'stagnantThresholdSeconds', 'must be non-negative');
    }
    if (disappearThresholdSeconds != null && disappearThresholdSeconds < 0) {
      throw ArgumentError.value(disappearThresholdSeconds, 'disappearThresholdSeconds', 'must be non-negative');
    }

    if (stagnantThresholdSeconds != null) {
      _stagnantThreshold = Duration(seconds: stagnantThresholdSeconds);
    }
    if (disappearThresholdSeconds != null) {
      _disappearThreshold = Duration(seconds: disappearThresholdSeconds);
    }

    _globalTracker.configureThresholds(stagnantThreshold: _stagnantThreshold, disappearThreshold: _disappearThreshold);
    for (final tracker in _areaTrackers.values) {
      tracker.configureThresholds(stagnantThreshold: _stagnantThreshold, disappearThreshold: _disappearThreshold);
    }
  }

  @override
  void setTarget(core_domain.Target target) {
    if (_target == target) return;
    if (_scheduler.isRunning) _scheduler.ensureWindowActive();

    final now = _nowProvider?.call() ?? DateTime.now();
    final windowStart = _scheduler.windowStartUtc?.toLocal() ?? ObservationScheduler.createStartLocal(now);
    final elapsed = now.toUtc().difference(windowStart.toUtc());
    final missing = elapsed.isNegative
        ? Duration.zero
        : elapsed > core_domain.kWindowDuration
        ? core_domain.kWindowDuration
        : elapsed;

    _closeOpenVisits();
    _globalTracker.reset();
    _areaTrackers.clear();
    _frameGapTracker.reset();
    _frameGapTracker.advanceTo(now.toUtc());
    _lastActualFrameAtUtc = null;
    _target = target;
    _targetResetAwaitingFrame = true;
    _targetResetRequiresStartupCoverage = !_scheduler.isRunning;
    _currentAggregator = ObservationAggregator(
      areaNameResolver: areaNameResolver,
      startBusiness: windowStart,
      missingDuration: missing,
      target: target,
    );
    _currentAggregator.ensureStateSample(core_domain.kGlobalAreaId);
    for (final area in _activeAreasCache) {
      _areaTrackers[area.id] = AreaTracker.local(
        area.id,
        stagnantThreshold: _stagnantThreshold,
        disappearThreshold: _disappearThreshold,
      );
      _currentAggregator.ensureStateSample(area.id);
    }

    if (!_isDisposed) state = state.copyWith(liveObservation: _snapshotCurrentWindow());
  }

  void setStagnantThresholdSeconds(int stagnantThresholdSeconds) {
    setThresholdSeconds(stagnantThresholdSeconds: stagnantThresholdSeconds);
  }

  void setDisappearThresholdSeconds(int disappearThresholdSeconds) {
    setThresholdSeconds(disappearThresholdSeconds: disappearThresholdSeconds);
  }

  /// Open visits and per-track histories are discarded when areas change.
  /// A track still in view may count as a new pass-by in the updated area.
  void onAreasChanged(List<core_domain.InterestArea> areas) {
    _areaTrackers.clear();
    for (final area in areas) {
      _areaTrackers[area.id] = AreaTracker.local(
        area.id,
        stagnantThreshold: _stagnantThreshold,
        disappearThreshold: _disappearThreshold,
      );
      _currentAggregator.ensureStateSample(area.id);
    }

    _scheduler.ensureWindowActive();
    state = state.copyWith(liveObservation: _snapshotCurrentWindow());
  }

  bool _areasHaveChanged(List<core_domain.InterestArea> newAreas) {
    if (newAreas.length != _activeAreasCache.length) return true;
    for (int i = 0; i < newAreas.length; i++) {
      if (newAreas[i] != _activeAreasCache[i]) return true;
    }
    return false;
  }

  void debugForceWindowEnd() {
    if (!_scheduler.isRunning) return;
    _scheduler.debugForceWindowEnd();
    _scheduler.ensureWindowActive();
    _broadcastLiveSnapshot(checkOneSecondThrottle: false);
  }

  @override
  void pause() {
    if (!_scheduler.isRunning || _isPaused) return;
    _isPaused = true;
    _pausedAtUtc = _nowProvider?.call().toUtc() ?? DateTime.now().toUtc();
    _pausedAtMonotonic = _monotonicNowProvider?.call();
    state = state.copyWith(status: core_domain.ObservationStatus.interrupted);
    _startSourceIssueTimer();
  }

  /// Resumes frame processing after accounting missing time through this instant.
  @override
  void resume() {
    if (!_scheduler.isRunning || !_isPaused) return;
    _advanceMissingWhileSourceStalled();
    _stopSourceIssueTimer();
    final resumedAtUtc = _nowProvider?.call().toUtc() ?? DateTime.now().toUtc();
    final pausedAtMonotonic = _pausedAtMonotonic;
    final pauseDuration = pausedAtMonotonic != null && _monotonicNowProvider != null
        ? _monotonicNowProvider.call() - pausedAtMonotonic
        : resumedAtUtc.difference(_pausedAtUtc!);
    if (pauseDuration > _observationEstimateResetAfter) {
      state = state.copyWith(observationStartUtc: resumedAtUtc);
    }
    _isPaused = false;
    _pausedAtUtc = null;
    _pausedAtMonotonic = null;
    _scheduler.ensureWindowActive();
    _forceNextFrameBroadcast = true;
  }

  @override
  void processFrame<T>(List<T> tracks, double rotationDegrees) {
    if (!_scheduler.isRunning || _isPaused) return;

    // The iOS landscape preview swaps the center reference, so its points already match area coordinates.
    bool areaContains(core_domain.InterestArea area, core_domain.PointData point) {
      final isSwappedRenderMode = UniversalPlatform.isIOS && _isLandscapeOrientation();
      if (rotationDegrees == 0.0 || isSwappedRenderMode) {
        final result = area.contains(point);
        return result;
      }
      final result = area.contains(_rotatePoint(point, -rotationDegrees));
      return result;
    }

    final now = _nowProvider?.call() ?? DateTime.now().toUtc();
    final actualFrameAtUtc = now.toUtc();
    final lastActualFrameAtUtc = _lastActualFrameAtUtc;
    if (lastActualFrameAtUtc != null && actualFrameAtUtc.isBefore(lastActualFrameAtUtc)) return;

    _closeOpenVisitsIfActualFrameGapExceeded(actualFrameAtUtc);

    _scheduler.ensureWindowActive();

    final aggregator = _currentAggregator;
    _targetResetAwaitingFrame = false;
    _targetResetRequiresStartupCoverage = false;
    _lastActualFrameAtUtc = actualFrameAtUtc;

    final frameTiming = _frameGapTracker.consumeFrameTiming(now);
    if (frameTiming.missingDuration > Duration.zero) {
      aggregator.addMissingDuration(frameTiming.missingDuration);
    }

    var elapsedSinceLastFrameMs = frameTiming.validDuration.inMilliseconds;
    final windowStartUtc = _scheduler.windowStartUtc;
    if (frameTiming.previousFrameAt == null && windowStartUtc != null) {
      // For a short startup delay, estimate presence from the window start using the first frame.
      final startDelay = now.difference(windowStartUtc);
      if (startDelay > Duration.zero && startDelay < kFrameGapJitterThreshold) {
        elapsedSinceLastFrameMs = startDelay.inMilliseconds;
      }
    }
    if (frameTiming.previousFrameAt != null &&
        windowStartUtc != null &&
        frameTiming.previousFrameAt!.toUtc().isBefore(windowStartUtc)) {
      elapsedSinceLastFrameMs = 0;
    }

    aggregator.incrementProcessedFrameCount();

    var confidenceRatioSum = 0.0;
    var confidenceSampleCount = 0;
    for (final track in tracks) {
      if (track is vision.TrackedObject) {
        if (!track.activated) continue;
        confidenceRatioSum += track.confidenceRatio;
        confidenceSampleCount++;
      }
    }
    aggregator.addConfidenceAggregate(confidenceRatioSum: confidenceRatioSum, sampleCount: confidenceSampleCount);

    _globalTracker.processFrame(
      tracks,
      aggregator,
      frameTimestampUtc: now,
      elapsedSinceLastFrameMs: elapsedSinceLastFrameMs,
      checkContains: (_) => true,
      checkInitialContains: (_) => true,
    );

    final areas = _activeAreasCache;
    for (final area in areas) {
      final tracker = _areaTrackers.putIfAbsent(
        area.id,
        () =>
            AreaTracker.local(area.id, stagnantThreshold: _stagnantThreshold, disappearThreshold: _disappearThreshold),
      );
      tracker.processFrame(
        tracks,
        aggregator,
        frameTimestampUtc: now,
        elapsedSinceLastFrameMs: elapsedSinceLastFrameMs,
        checkContains: (t) => areaContains(area, core_domain.PointData.fromOffset(t.center)),
        checkInitialContains: (t) => areaContains(area, core_domain.PointData.fromOffset(t.initialCenter)),
      );
    }

    final forceBroadcast = _forceNextFrameBroadcast;
    _forceNextFrameBroadcast = false;
    final statusChanged = state.status != core_domain.ObservationStatus.started;
    _broadcastLiveSnapshot(
      checkOneSecondThrottle: !forceBroadcast && !statusChanged,
      status: core_domain.ObservationStatus.started,
    );
  }

  /// Returns the current occupancy count for a specific area (global or local).
  ///
  /// Returns 0 if the area has no tracker or no active aggregator.
  int getCurrentCount(int areaId) => areaId == core_domain.kGlobalAreaId
      ? _globalTracker.lastFrameOccupancy
      : (_areaTrackers[areaId]?.lastFrameOccupancy ?? 0);

  /// Returns cumulative emitted pass-by events for a specific area.
  ///
  /// The count grows since the tracker's last reset. A track may be counted
  /// again if its ID is evicted from the bounded de-duplication history.
  int getTotalCount(int areaId) => areaId == core_domain.kGlobalAreaId
      ? _globalTracker.passByTotalCount
      : (_areaTrackers[areaId]?.passByTotalCount ?? 0);

  void _startSourceIssueTimer() {
    if (_isDisposed) return;
    _advanceMissingWhileSourceStalled();
    _sourceIssueTimer ??= Timer.periodic(const Duration(seconds: 1), (_) => _advanceMissingWhileSourceStalled());
  }

  void _stopSourceIssueTimer() {
    _sourceIssueTimer?.cancel();
    _sourceIssueTimer = null;
  }

  void _closeOpenVisits() {
    _globalTracker.discardOpenVisits();
    for (final tracker in _areaTrackers.values) {
      tracker.discardOpenVisits();
    }
  }

  bool _closeOpenVisitsIfActualFrameGapExceeded(DateTime atUtc) {
    final lastActualFrameAtUtc = _lastActualFrameAtUtc;
    if (lastActualFrameAtUtc == null || atUtc.difference(lastActualFrameAtUtc) <= _maxVisitContinuityGap) {
      return false;
    }

    _closeOpenVisits();
    return true;
  }

  void _accountFrameTailAtWindowBoundary() {
    final windowEnd = _scheduler.windowEndUtc;
    if (windowEnd == null) return;
    final nowUtc = _nowProvider?.call().toUtc() ?? DateTime.now().toUtc();
    final effectiveEnd = windowEnd.isAfter(nowUtc) ? nowUtc : windowEnd;
    final continuityLost = _closeOpenVisitsIfActualFrameGapExceeded(effectiveEnd);
    final frameInterval = _frameGapTracker.consumeFrameTiming(effectiveEnd);

    if (!continuityLost && frameInterval.validDuration > Duration.zero) {
      final frameDeltaMs = frameInterval.validDuration.inMilliseconds;
      _globalTracker.addPresenceForLastFrame(_currentAggregator, frameDeltaMs);
      for (final tracker in _areaTrackers.values) {
        tracker.addPresenceForLastFrame(_currentAggregator, frameDeltaMs);
      }
    }

    if (frameInterval.missingDuration > Duration.zero) {
      _currentAggregator.addMissingDuration(frameInterval.missingDuration);
    }
  }

  void _broadcastLiveSnapshot({required bool checkOneSecondThrottle, core_domain.ObservationStatus? status}) {
    if (_isDisposed) return;

    final now = _nowProvider?.call() ?? DateTime.now().toUtc();
    final last = _lastStateEmittedAtUtc;
    if (!checkOneSecondThrottle || (last == null || now.difference(last) >= const Duration(seconds: 1))) {
      _lastStateEmittedAtUtc = now;
      state = state.copyWith(liveObservation: _snapshotCurrentWindow(), status: status ?? state.status);
    }
  }

  @override
  core_domain.Observation liveObservation() {
    final now = _nowProvider?.call() ?? DateTime.now();
    final currentWindowStart = ObservationScheduler.createStartLocal(now);
    if (!_currentAggregator.startBusiness.toUtc().isAtSameMomentAs(currentWindowStart.toUtc())) {
      if (_scheduler.isRunning) {
        _scheduler.ensureWindowActive();
      } else {
        _currentAggregator = ObservationAggregator(
          areaNameResolver: areaNameResolver,
          startBusiness: currentWindowStart,
          missingDuration: now.toUtc().difference(currentWindowStart.toUtc()),
          target: _target,
        );
        _currentAggregator.ensureStateSample(core_domain.kGlobalAreaId);
        for (final areaId in _areaTrackers.keys) {
          _currentAggregator.ensureStateSample(areaId);
        }
      }
    }

    return _snapshotCurrentWindow();
  }

  core_domain.Observation _snapshotCurrentWindow() {
    final now = _nowProvider?.call() ?? DateTime.now().toUtc();
    final elapsedSeconds = now.toUtc().difference(_currentAggregator.startBusiness.toUtc()).inSeconds;
    return _currentAggregator.snapshot(elapsedSeconds: elapsedSeconds);
  }

  void _advanceMissingWhileSourceStalled() {
    if (_isDisposed || !_isPaused) return;

    _scheduler.ensureWindowActive();
    final aggregator = _currentAggregator;

    final now = _nowProvider?.call() ?? DateTime.now().toUtc();
    final missingGap = _frameGapTracker.consumeGap(now, ignoreJitterThreshold: true);
    if (missingGap > Duration.zero) {
      aggregator.addMissingDuration(missingGap);
    }
    _broadcastLiveSnapshot(checkOneSecondThrottle: false);
  }

  /// Mirrors `OrientationBuilder`'s `Orientation.landscape` check for the
  /// primary view, without requiring a `BuildContext` inside this notifier.
  bool _isLandscapeOrientation() {
    final views = PlatformDispatcher.instance.views;
    if (views.isEmpty) return false;
    final view = views.first;
    final logicalSize = view.physicalSize / view.devicePixelRatio;
    final result = logicalSize.width > logicalSize.height;
    return result;
  }

  core_domain.PointData _rotatePoint(core_domain.PointData point, double degrees) {
    if (degrees == 0) return point;
    final radians = degrees * (math.pi / 180);
    final cosValue = math.cos(radians);
    final sinValue = math.sin(radians);
    return core_domain.PointData(
      dx: point.dx * cosValue - point.dy * sinValue,
      dy: point.dx * sinValue + point.dy * cosValue,
    );
  }

  ObservationAggregator _buildDefaultAggregator() {
    final now = _nowProvider?.call() ?? DateTime.now();
    return ObservationAggregator(
      areaNameResolver: areaNameResolver,
      startBusiness: now.isUtc ? now.toLocal() : now,
      missingDuration: Duration.zero,
      target: _target,
    );
  }
}
