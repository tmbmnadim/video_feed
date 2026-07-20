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
  final VideoPlayerController _playerController;
  const VideoPlayerState(VideoPlayerController playerController)
    : _playerController = playerController;

  VideoPlayerValue get playerValue => _playerController.value;

  bool get isLoading {
    return playerValue.isBuffering || !playerValue.isInitialized;
  }

  bool get isInitialized {
    return playerValue.isInitialized;
  }

  VideoPlayerState copyWith({VideoPlayerController? playerController}) {_playerController.value;
    return VideoPlayerState(_playerController);
  }
}
