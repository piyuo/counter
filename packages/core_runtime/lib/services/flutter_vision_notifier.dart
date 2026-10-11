// TOC:
// - FlutterVisionRuntimeService: runtime adapter over flutter_vision controllers
// - start/stop: full session lifecycle
// - changeVideoSource/changeDetection/changeDetectionParams: explicit runtime transitions
// - telemetry bridge: finalized window snapshots -> TelemetryService queue

import 'dart:async';

import 'package:camera/camera.dart';
import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/core_runtime.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_vision/flutter_vision.dart' as vision;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'vision_observation_event_handler.dart';

part 'flutter_vision_notifier.g.dart';

@Riverpod(keepAlive: true)
class FlutterVisionNotifier extends _$FlutterVisionNotifier implements core_domain.VisionService {
  FlutterVisionNotifier();

  vision.VisionController? _activeController;
  int _callbackGeneration = 0;
  bool _telemetryUploadStarted = false;

  List<core_domain.InterestArea> _interestAreas = const [];

  @override
  core_domain.VisionState build() {
    ref.onDispose(() {
      stop();
    });
    return core_domain.VisionState();
  }

  @override
  Future<void> stop() async {
    _callbackGeneration++;
    final controller = _activeController;
    _activeController = null;
    ref.read(observationProvider.notifier).stop();
    ref.read(interestAreaProvider.notifier).stop();
    // Calculate and log usage duration
    if (state.startTime != null) {
      final lastUsageDuration = DateTime.now().difference(state.startTime!);
      ref
          .read(core_domain.usageServiceProvider)
          .logEvent(core_domain.VisionStopEvent(usageDuration: lastUsageDuration));
      state = state.copyWith(startTime: null);
    }
    if (_telemetryUploadStarted) {
      ref.read(core_domain.telemetryServiceProvider).stopPeriodicUpload();
      _telemetryUploadStarted = false;
    }
    await controller?.stop();
  }

  @override
  Future<void> start({
    required core_domain.VideoSource videoSource,
    required core_domain.Target detectionType,
    required core_domain.DetectionParams detectionParams,
    required List<core_domain.InterestArea> interestAreaDatas,
    required bool isTrackIdVisible,
  }) async {
    _interestAreas = interestAreaDatas;
    state = state.copyWith(startTime: DateTime.now());
    appkit.logDebug('[VisionRuntime] Vision service started');

    await _restartWithConfig(
      videoSource: videoSource,
      detection: detectionType,
      detectionParams: detectionParams,
      isTrackIdVisible: isTrackIdVisible,
    );
    ref
        .read(core_domain.usageServiceProvider)
        .logEvent(core_domain.VisionStartEvent(source: core_domain.getVideoSourceName(videoSource)));
  }

  Future<vision.VisionInput> _buildVisionInput(core_domain.VideoSource videoSource) async {
    return switch (videoSource) {
      core_domain.CameraVideoSource cameraSource => vision.CameraInput(
        description: await _resolveCameraDescription(cameraSource.cameraIndex),
      ),
      core_domain.WebcamVideoSource webcamSource => vision.WebcamInput(deviceId: webcamSource.webcamIndex),
      core_domain.FileVideoSource fileSource => vision.FileInput(filePath: fileSource.path),
      core_domain.LiveVideoSource liveSource => vision.LiveInput(url: liveSource.url),
      core_domain.UnspecifiedVideoSource() => throw StateError('Cannot build input for unspecified video source'),
    };
  }

  Future<CameraDescription> _resolveCameraDescription(int cameraIndex) async {
    final cameraDescriptions = await availableCameras();
    if (cameraDescriptions.isEmpty) {
      throw StateError('No camera found');
    }

    final descriptionIndex = cameraIndex >= 0 && cameraIndex < cameraDescriptions.length ? cameraIndex : 0;
    return cameraDescriptions[descriptionIndex];
  }

  Future<void> _restartWithConfig({
    required core_domain.VideoSource videoSource,
    required core_domain.Target detection,
    required core_domain.DetectionParams detectionParams,
    required bool isTrackIdVisible,
  }) async {
    await stop();
    final observationService = ref.read(core_domain.observationServiceProvider);
    observationService.setThresholdSeconds(
      stagnantThresholdSeconds: detectionParams.stagnantThresholdSeconds,
      disappearThresholdSeconds: detectionParams.disappearThresholdSeconds,
    );
    observationService.setTarget(detection);
    observationService.start();

    ref
        .read(interestAreaProvider.notifier)
        .start(
          _interestAreas,
          onPersist: (List<core_domain.InterestArea> activeAreas) {
            if (_interestAreas == activeAreas) {
              return;
            }
            _interestAreas = activeAreas;

            if (_activeController != null) {
              final appController = ref.read(core_domain.appProvider.notifier);
              unawaited(appController.saveInterestAreaDatas(activeAreas));
            }
          },
        );

    final detectionModel = await _buildDetectionModel(detection);
    //    final reidModel = await _buildReidModel(detection);
    final visionParams = detectionParamsToVisionParams(detectionParams);

    _activeController = ref.read(vision.visionProvider.notifier);
    final visionInput = await _buildVisionInput(videoSource);
    final observationEventHandler = VisionObservationEventHandler(observationService);
    final callbackGeneration = _callbackGeneration;
    _activeController!.setEventCallback((event) {
      if (callbackGeneration != _callbackGeneration) return;
      observationEventHandler.handleEvent(event);
    });
    _activeController!.setTrackedObjectsCallback((List<vision.TrackedObject> trackedObjects, double rotationDegrees) {
      if (callbackGeneration != _callbackGeneration) return;
      observationEventHandler.handleFrame(trackedObjects, rotationDegrees);
    });

    await _activeController!.start(
      detectionModel: detectionModel,
      //reidModel: reidModel,
      params: visionParams,
      input: visionInput,
      isTrackIdVisible: isTrackIdVisible,
    );

    try {
      if (!_telemetryUploadStarted) {
        ref.read(core_domain.telemetryServiceProvider).startPeriodicUpload();
        _telemetryUploadStarted = true;
      }
    } catch (error, stackTrace) {
      appkit.logWarning('[VisionRuntime] Failed to start telemetry bridge: $error');
      appkit.logDebug('[VisionRuntime] Telemetry bridge error stack trace: $stackTrace');
    }
  }

  @override
  Future<bool> isVideoTypeChanged(core_domain.VideoSource videoSource) async {
    if (_activeController == null) {
      appkit.logDebug('[VisionRuntime] isVideoTypeChanged called before start()');
      return false;
    }
    final currentInput = _activeController!.getInput();
    if (currentInput == null) {
      return false;
    }

    final newInput = await _buildVisionInput(videoSource);
    if (currentInput.getInputType() != newInput.getInputType()) {
      return true;
    }
    return false;
  }

  @override
  Future<void> setVideoSource(core_domain.VideoSource videoSource) async {
    if (_activeController == null) {
      appkit.logDebug('[VisionRuntime] setVideoSource called before start()');
      return;
    }
    final newInput = await _buildVisionInput(videoSource);
    await _activeController!.setInput(newInput);
  }

  @override
  Future<void> setParams(core_domain.DetectionParams detectionParams) async {
    if (_activeController == null) {
      appkit.logDebug('[VisionRuntime] setVideoSource called before start()');
      return;
    }
    final newParams = detectionParamsToVisionParams(detectionParams);
    await _activeController!.setParams(newParams);

    final countController = ref.read(observationProvider.notifier);
    countController.setThresholdSeconds(
      stagnantThresholdSeconds: detectionParams.stagnantThresholdSeconds,
      disappearThresholdSeconds: detectionParams.disappearThresholdSeconds,
    );
  }

  @override
  void setTrackIdVisible(bool visible) {
    if (_activeController == null) {
      appkit.logDebug('[VisionRuntime] setTrackIdVisible called before start()');
      return;
    }
    _activeController!.setTrackIdVisible(visible);
  }

  Future<vision.ModelDefine> _buildDetectionModel(core_domain.Target detection) {
    return switch (detection) {
      core_domain.Target.people => vision.ModelDefine.human(),
      core_domain.Target.vehicle => vision.ModelDefine.vehicle(),
    };
  }

  /* disable for now, cause reid has privacy issue and performance issue, and we don't have a good reid model for vehicle yet
  Future<vision.ModelDefine?> _buildReidModel(core_domain.Target detection) {
    return switch (detection) {
      core_domain.DetectionHuman() => vision.ModelDefine.humanReid(),
      core_domain.DetectionVehicle() => Future<vision.ModelDefine?>.value(null),
    };
  }
*/
}
