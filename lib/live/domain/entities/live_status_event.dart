enum LiveStatusEventType { liveStarted, liveEnded }

class LiveStatusEvent {
  final LiveStatusEventType type;
  final String videoId;

  const LiveStatusEvent({required this.type, required this.videoId});
}
