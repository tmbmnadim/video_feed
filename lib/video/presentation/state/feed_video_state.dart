import 'package:video/video/domain/entities/feed_video_details.dart';

const _unset = Object();

class FeedVideoState {
  final List<FeedVideoDetails> videos;
  final int currentIdx;
  final bool isLoading;
  final String? error;
  final FeedVideoDetails? selectedVideo;
  final bool? isHealthy;

  FeedVideoState({
    required this.videos,
    this.currentIdx = 0,
    this.isLoading = false,
    this.error,
    this.selectedVideo,
    this.isHealthy,
  });

  static FeedVideoState initial() => FeedVideoState(videos: []);

  FeedVideoState copyWith({
    List<FeedVideoDetails>? videos,
    int? currentIdx,
    bool? isLoading,
    Object? error = _unset,
    Object? selectedVideo = _unset,
    Object? isHealthy = _unset,
  }) {
    return FeedVideoState(
      videos: videos ?? this.videos,
      currentIdx: currentIdx ?? this.currentIdx,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _unset) ? this.error : error as String?,
      selectedVideo: identical(selectedVideo, _unset)
          ? this.selectedVideo
          : selectedVideo as FeedVideoDetails?,
      isHealthy: identical(isHealthy, _unset) ? this.isHealthy : isHealthy as bool?,
    );
  }
}
