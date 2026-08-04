import 'package:video/video/domain/entities/feed_video_details.dart';

class FeedVideoModel extends FeedVideoDetails {
  const FeedVideoModel({
    required super.id,
    required super.thumbnail,
    required super.videoUrl,
    required super.caption,
    required super.hashtags,
    required super.isLive,
    required super.width,
    required super.height,
  });

  factory FeedVideoModel.fromJson(Map<String, dynamic> json) {
    return FeedVideoModel(
      id: json['id'] as String,
      thumbnail: json['thumbnail'] as String,
      videoUrl: json['videoUrl'] as String,
      caption: json['caption'] as String,
      hashtags: (json['hashtags'] as List).cast<String>(),
      isLive: json['isLive'] as bool,
      width: json['width'] as int,
      height: json['height'] as int,
    );
  }
}
