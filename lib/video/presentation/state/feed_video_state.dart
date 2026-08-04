import 'package:video/video/domain/entities/feed_video_details.dart';

const _unset = Object();

class FeedVideoState {
  final List<FeedVideoDetails> videos;
  final int currentIdx;
  final bool isLoading;
  final String? error;

  FeedVideoState({
    required this.videos,
    this.currentIdx = 0,
    this.isLoading = false,
    this.error,
  });

  static FeedVideoState initial() => FeedVideoState(videos: []);

  FeedVideoState copyWith({
    List<FeedVideoDetails>? videos,
    int? currentIdx,
    bool? isLoading,
    Object? error = _unset,
  }) {
    return FeedVideoState(
      videos: videos ?? this.videos,
      currentIdx: currentIdx ?? this.currentIdx,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _unset) ? this.error : error as String?,
    );
  }
}