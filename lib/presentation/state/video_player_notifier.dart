import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/presentation/state/video_player_state.dart';
import 'package:video_player/video_player.dart';

final videoPlayerProvider = NotifierProvider.autoDispose
    .family<VideoPlayerNotifier, VideoPlayerState, String>(
      VideoPlayerNotifier.new,
    );

class VideoPlayerNotifier extends Notifier<VideoPlayerState> {
  final String videoUrl;
  VideoPlayerNotifier(this.videoUrl);

  @override
  VideoPlayerState build() {
    return VideoPlayerState();
  }

  Future<void> initialize() async {
    try {
      if(state.isInitialized) return;
      final uri = Uri.tryParse(videoUrl);
      if(uri == null) {
        state = state.copyWith(errorMessage: "VideoPlayerNotifier<initialize>: Failed to initialize Video Player Controller! Invalid or Empty Uri!");
        return;
      }
      state = state.copyWith(playerController: VideoPlayerController.networkUrl(uri));
      await state.playerController!.initialize();
      await state.playerController!.setLooping(true);
    } catch (e, s) {
      log("VideoPlayerNotifier<initialize>: $e", stackTrace: s);
    }
  }

  Future<void> play() async {
    try {
      if (!state.isInitialized) await initialize();
      await state.playerController!.play();
    } catch (e, s) {
      log("VideoPlayerNotifier<play>: $e", stackTrace: s);
    }
  }

  Future<void> pause() async {
    try {
      if (!state.isInitialized) await initialize();
      if (!state.isPlaying) {
        log("VideoPlayerNotifier<pause>: Video is not playing!");
        return;
      }
      await state.playerController!.pause();
    } catch (e, s) {
      log("VideoPlayerNotifier<pause>: $e", stackTrace: s);
    }
  }

  Future<void> goto(int seconds) async {}
}
