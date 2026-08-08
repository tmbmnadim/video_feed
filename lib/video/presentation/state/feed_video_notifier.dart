import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/presentation/state/feed_video_state.dart';
import 'package:video/video/presentation/state/video_providers.dart';

final feedVideoProvider =
    NotifierProvider.autoDispose<FeedVideoController, FeedVideoState>(
      FeedVideoController.new,
    );

class FeedVideoController extends Notifier<FeedVideoState> {
  @override
  FeedVideoState build() {
    Future.microtask(fetchVideos);
    return FeedVideoState.initial();
  }

  Future<void> fetchVideos() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final videos = await ref.read(getVideosProvider)();
      state = state.copyWith(videos: videos, isLoading: false, currentIdx: 0);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchVideo(String videoId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final video = await ref.read(getVideoProvider)(videoId);
      state = state.copyWith(selectedVideo: video, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> checkHealth() async {
    try {
      final health = await ref.read(checkHealthProvider)();
      state = state.copyWith(isHealthy: health.isOk);
    } catch (_) {
      state = state.copyWith(isHealthy: false);
    }
  }

  bool onNotification(ScrollNotification notification, double itemHeight) {
    state = state.copyWith(currentIdx: (notification.metrics.pixels / itemHeight).round());
    return true;
  }
}
