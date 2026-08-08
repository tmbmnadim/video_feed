import 'package:video/live/domain/entities/live_status_event.dart';

class LiveStatusEventModel extends LiveStatusEvent {
  const LiveStatusEventModel({required super.type, required super.videoId});

  factory LiveStatusEventModel.fromJson(Map<String, dynamic> json) {
    return LiveStatusEventModel(
      type: switch (json['type'] as String) {
        'live_started' => LiveStatusEventType.liveStarted,
        'live_ended' => LiveStatusEventType.liveEnded,
        final other => throw FormatException('Unknown live status event type: $other'),
      },
      videoId: json['videoId'] as String,
    );
  }
}
