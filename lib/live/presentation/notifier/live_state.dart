import 'package:rtmp_streaming/rtmp_streaming.dart';
import 'package:video/live/domain/entities/live_status_event.dart';
import 'package:video/live/domain/entities/live_stream_details.dart';

enum CameraStatus { initial, loading, error, success }

enum LiveStateStatus { initial, loading, error, success }

class LiveState {
  final CameraController? cameraController;
  final CameraStatus cameraStatus;
  final String? cameraError;
  final LiveStreamDetails? streamDetails;
  final LiveStateStatus streamKeyStatus;
  final String? streamKeyError;
  final LiveStateStatus sessionActionStatus;
  final String? sessionActionError;
  final LiveStatusEvent? lastStatusEvent;

  LiveState({
    this.cameraController,
    this.cameraStatus = CameraStatus.initial,
    this.cameraError,
    this.streamDetails,
    this.streamKeyStatus = LiveStateStatus.initial,
    this.streamKeyError,
    this.sessionActionStatus = LiveStateStatus.initial,
    this.sessionActionError,
    this.lastStatusEvent,
  });

  LiveState copyWith({
    CameraController? cameraController,
    CameraStatus? cameraStatus,
    String? cameraError,
    LiveStreamDetails? streamDetails,
    LiveStateStatus? streamKeyStatus,
    String? streamKeyError,
    LiveStateStatus? sessionActionStatus,
    String? sessionActionError,
    LiveStatusEvent? lastStatusEvent,
  }) {
    return LiveState(
      cameraController: cameraController ?? this.cameraController,
      cameraStatus: cameraStatus ?? this.cameraStatus,
      cameraError: cameraError,
      streamDetails: streamDetails ?? this.streamDetails,
      streamKeyStatus: streamKeyStatus ?? this.streamKeyStatus,
      streamKeyError: streamKeyError,
      sessionActionStatus: sessionActionStatus ?? this.sessionActionStatus,
      sessionActionError: sessionActionError,
      lastStatusEvent: lastStatusEvent ?? this.lastStatusEvent,
    );
  }
}
