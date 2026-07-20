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
  final VideoPlayerController playerController;
  const VideoPlayerState(this.playerController);

  VideoPlayerValue get playerValue => playerController.value;

  bool get isLoading => playerValue.isBuffering || !playerValue.isInitialized;

  bool get isInitialized => playerValue.isInitialized;

  bool get isPlaying => playerValue.isInitialized;

  VideoPlayerState copyWith() {
    return VideoPlayerState(playerController);
  }
}
