import 'dart:async';
import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rtmp_streaming/rtmp_streaming.dart';
import 'package:video/live/domain/entities/live_status_event.dart';
import 'package:video/live/presentation/notifier/live_providers.dart';
import 'package:video/live/presentation/notifier/live_state.dart';

final liveProvider = NotifierProvider.autoDispose<LiveNotifier, LiveState>(
  LiveNotifier.new,
);

class LiveNotifier extends Notifier<LiveState> {
  CameraController? controller;
  StreamSubscription<LiveStatusEvent>? _liveStatusSubscription;

  @override
  LiveState build() {
    ref.onDispose(() {
      controller?.dispose();
      _liveStatusSubscription?.cancel();
    });
    _initCamera();
    _watchLiveStatus();
    return LiveState(cameraStatus: CameraStatus.loading);
  }

  Future<void> _initCamera() async {
    try {
      final statuses = await [Permission.camera, Permission.microphone].request();
      if (statuses[Permission.camera] != PermissionStatus.granted ||
          statuses[Permission.microphone] != PermissionStatus.granted) {
        throw CameraException(
          'permission_denied',
          'Camera and microphone permissions are required to go live.',
        );
      }

      final cameras = await availableCameras();
      final frontCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      final newController = CameraController(ResolutionPreset.medium, enableAudio: true);
      await newController.initialize(frontCamera);

      controller = newController;
      state = state.copyWith(
        cameraController: newController,
        cameraStatus: CameraStatus.success,
      );
    } catch (e, s) {
      log("LiveNotifier<_initCamera>: $e\n$s");
      state = state.copyWith(cameraStatus: CameraStatus.error, cameraError: e.toString());
    }
  }

  void _watchLiveStatus() {
    _liveStatusSubscription = ref.read(watchLiveStatusProvider)().listen(
      (event) {
        state = state.copyWith(lastStatusEvent: event);
        
        if (event.type == LiveStatusEventType.liveEnded &&
            event.videoId == state.streamDetails?.videoId) {
          controller?.stopRecordingOrStreaming();
        }
      },
      onError: (e, s) => log("LiveNotifier<watchLiveStatus>: $e\n$s"),
    );
  }

  Future<void> startLiveStream() async {
    try {
      await fetchStreamKey(title: 'Test', caption: 'Omae wa mou shindeiruu', hashtags: ["AraaAraa"]);
      final streamDetails = state.streamDetails;
      if (streamDetails == null) return;
      
      await controller?.setAudioSettings(128 * 1024);
      await controller?.setVideoSettings(bitrate: 1500 * 1024);
      await controller?.setFrameRate(30);

      log("Stream URL: ${streamDetails.ingestUrl}");
      await controller?.startVideoStreaming(streamDetails.ingestUrl);
      await confirmLiveSession();
    } catch (e, s) {
      log("LiveNotifier<startLiveStream>: $e\n$s");
    }
  }

  Future<void> endLiveStream() async {
    final videoId = state.streamDetails?.videoId;
    if (videoId == null) return;

    state = state.copyWith(sessionActionStatus: LiveStateStatus.loading, sessionActionError: null);
    try {
      await controller?.stopVideoStreaming();
      final updated = await ref.read(endLiveSessionProvider)(videoId);
      state = state.copyWith(
        streamDetails: updated,
        sessionActionStatus: LiveStateStatus.success,
      );
    } catch (e, s) {
      log("LiveNotifier<endLiveStream>: $e\n$s");
      state = state.copyWith(
        sessionActionStatus: LiveStateStatus.error,
        sessionActionError: e.toString(),
      );
    }
  }

  Future<void> fetchStreamKey({
    required String title,
    required String caption,
    required List<String> hashtags,
  }) async {
    state = state.copyWith(streamKeyStatus: LiveStateStatus.loading, streamKeyError: null);
    try {
      final previewSize = controller?.value.previewSize;
      final streamDetails = await ref.read(fetchStreamKeyProvider)(
        title: title,
        caption: caption,
        hashtags: hashtags,
        width: previewSize?.width.toInt() ?? 0,
        height: previewSize?.height.toInt() ?? 0,
      );
      state = state.copyWith(
        streamDetails: streamDetails,
        streamKeyStatus: LiveStateStatus.success,
      );
    } catch (e, s) {
      log("LiveNotifier<fetchStreamKey>: $e\n$s");
      state = state.copyWith(
        streamKeyStatus: LiveStateStatus.error,
        streamKeyError: e.toString(),
      );
    }
  }

  Future<void> confirmLiveSession() async {
    final videoId = state.streamDetails?.videoId;
    if (videoId == null) return;

    state = state.copyWith(sessionActionStatus: LiveStateStatus.loading, sessionActionError: null);
    try {
      final updated = await ref.read(confirmLiveSessionProvider)(videoId);
      state = state.copyWith(
        streamDetails: updated,
        sessionActionStatus: LiveStateStatus.success,
      );
    } catch (e, s) {
      log("LiveNotifier<confirmLiveSession>: $e\n$s");
      state = state.copyWith(
        sessionActionStatus: LiveStateStatus.error,
        sessionActionError: e.toString(),
      );
    }
  }
}
