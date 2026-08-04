import 'package:video/video/domain/entities/feed_video_details.dart';

abstract class VideoRepository {
  Future<List<FeedVideoDetails>> getVideos({bool? isLive, int? limit, int? offset});

  Future<FeedVideoDetails> getVideo(String videoId);
}
