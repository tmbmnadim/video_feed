import 'package:video/video/domain/entities/feed_video_details.dart';

class FeedVideoState {
  final List<FeedVideoDetails> videos;
  final int currentIdx;

  FeedVideoState({required this.videos, this.currentIdx = 0,});

  static FeedVideoState initial() => FeedVideoState(videos: []);

  FeedVideoState copyWith({
    List<FeedVideoDetails>? videos,
    int? currentIdx,
  }) {
    return FeedVideoState(
      videos: videos ?? this.videos,
      currentIdx: currentIdx ?? this.currentIdx,
    );
  }
}