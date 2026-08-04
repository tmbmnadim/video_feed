import 'package:video_player/video_player.dart';

enum VideoPlayerStatus {
  uninitialized,
  initialized,
  playing,
  paused,
  ended,
  looping,
}

class VideoPlayerState {
  final VideoPlayerController? playerController;
  final int played;
  final String? errorMessage;

  const VideoPlayerState({
    this.playerController,
    this.played = 0,
    this.errorMessage,
  });

  VideoPlayerValue? get playerValue {
    return playerController?.value;
  }

  bool get isLoading =>
      playerValue?.isBuffering ??
      false || !(playerValue?.isInitialized ?? false);

  bool get isPaused =>
      !(playerValue?.isPlaying ?? false) ||
      !(playerValue?.isCompleted ?? false);

  bool get isCompleted => playerValue?.isCompleted ?? false;

  bool get isInitialized => playerValue?.isInitialized ?? false;

  bool get isPlaying => playerValue?.isPlaying ?? false;

  VideoPlayerState copyWith({
    VideoPlayerController? playerController,
    int? played,
    String? errorMessage,
  }) {
    return VideoPlayerState(
      playerController: playerController ?? this.playerController,
      played: played ?? this.played,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
