import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/presentation/state/video_player_state.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerNotifier extends Notifier<VideoPlayerState> {
  final Uri videoUri;
  VideoPlayerNotifier(this.videoUri);

  @override
  VideoPlayerState build() {
    return VideoPlayerState(VideoPlayerController.networkUrl(videoUri));
  }

  Future<void> initialize() async {
    try {
      await state.playerController.initialize();
      await state.playerController.setLooping(true);
    } catch (e, s) {
      log("VideoPlayerNotifier<initialize>: $e", stackTrace: s);
    }
  }

  Future<void> play() async {
    try {
      if(!state.isInitialized) await initialize();
      await state.playerController.play();
    } catch (e, s) {
      log("VideoPlayerNotifier<play>: $e", stackTrace: s);
    }
  }

  Future<void> pause() async {
    try {
      if(!state.isInitialized) await initialize();
      if(!state.isPlaying) {
        log("VideoPlayerNotifier<pause>: Video is not playing!");
        return;
      }
      await state.playerController.play();
    } catch (e, s) {
      log("VideoPlayerNotifier<pause>: $e", stackTrace: s);
    }}

  Future<void> goto(int seconds) async {}
}
