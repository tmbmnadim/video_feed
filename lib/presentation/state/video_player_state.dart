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
  final String? errorMessage;
  
  const VideoPlayerState({
    this.playerController,
    this.errorMessage,
  });

  VideoPlayerValue? get playerValue {
    return playerController?.value;
  }

  bool get isLoading => playerValue?.isBuffering??false || !(playerValue?.isInitialized??false);

  bool get isInitialized => playerValue?.isInitialized??false;

  bool get isPlaying => playerValue?.isPlaying??false;

  VideoPlayerState copyWith({
    VideoPlayerController? playerController,
    String? errorMessage,
  }) {
    return VideoPlayerState(
      playerController: playerController ?? this.playerController,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
