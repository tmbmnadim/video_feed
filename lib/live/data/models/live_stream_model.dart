import 'package:video/live/domain/entities/live_stream_details.dart';

class LiveStreamModel extends LiveStreamDetails {
  const LiveStreamModel({
    required super.videoId,
    required super.streamKey,
    required super.ingestUrl,
    required super.playbackUrl,
    required super.status,
    required super.title,
    required super.caption,
    required super.hashtags,
    super.startedAt,
    super.endedAt,
  });

  factory LiveStreamModel.fromJson(Map<String, dynamic> json) {
    return LiveStreamModel(
      videoId: json['videoId'] as String,
      streamKey: json['streamKey'] as String,
      ingestUrl: json['ingestUrl'] as String,
      playbackUrl: json['playbackUrl'] as String,
      status: json['status'] as String,
      title: json['title'] as String,
      caption: json['caption'] as String,
      hashtags: (json['hashtags'] as List).cast<String>(),
      startedAt: json['startedAt'] as String?,
      endedAt: json['endedAt'] as String?,
    );
  }
}
