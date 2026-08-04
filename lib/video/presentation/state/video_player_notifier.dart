import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video/video/presentation/state/video_player_state.dart';
import 'package:video_player/video_player.dart';

final videoPlayerProvider = NotifierProvider.autoDispose
    .family<VideoPlayerNotifier, VideoPlayerState, String>(
      VideoPlayerNotifier.new,
    );

class VideoPlayerNotifier extends Notifier<VideoPlayerState>
    with WidgetsBindingObserver {
  final String videoUrl;
  VideoPlayerNotifier(this.videoUrl);

  Future<void>? _initializeFuture;

  VideoPlayerController? _controller;

  @override
  VideoPlayerState build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      log("VideoPlayerNotifier<dispose>: Disposing controller for $videoUrl");
      WidgetsBinding.instance.removeObserver(this);
      _controller?.removeListener(_onControllerUpdate);
      _controller?.dispose();
    });
    Future.microtask(initialize);
    return VideoPlayerState();
  }

  void _onControllerUpdate() {
    int played = state.played;
    if (_controller?.value.isCompleted ?? false) {
      played++;
    }
    state = state.copyWith(playerController: _controller, played: played);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      pause();
    }
  }

  Future<void> initialize() {
    return _initializeFuture ??= _initialize();
  }

  Future<void> _initialize() async {
    try {
      log(
        "VideoPlayerNotifier<initialize>: Starting Initialization for $videoUrl",
      );
      final uri = Uri.tryParse(videoUrl);
      if (uri == null) {
        state = state.copyWith(
          errorMessage:
              "VideoPlayerNotifier<initialize>: Failed to initialize Video Player Controller! Invalid or Empty Uri!",
        );
        return;
      }
      _controller = VideoPlayerController.networkUrl(uri);
      _controller!.addListener(_onControllerUpdate);
      state = state.copyWith(playerController: _controller);
      await _controller!.initialize();
      await _controller!.setLooping(true);
    } catch (e, s) {
      log("VideoPlayerNotifier<initialize>: $e", stackTrace: s);
    }
  }

  Future<void> togglePlay() async {
    if (state.isPlaying) {
      pause();
    } else if (state.isPaused || state.isCompleted) {
      play();
    }
  }

  Future<void> play() async {
    try {
      await initialize();
      await state.playerController?.play();
    } catch (e, s) {
      log("VideoPlayerNotifier<play>: $e", stackTrace: s);
    }
  }

  Future<void> pause() async {
    try {
      await initialize();
      if (!state.isPlaying) {
        log("VideoPlayerNotifier<pause>: Video is not playing!");
        return;
      }
      await state.playerController?.pause();
    } catch (e, s) {
      log("VideoPlayerNotifier<pause>: $e", stackTrace: s);
    }
  }

  Future<void> goto(int seconds) async {}
}
