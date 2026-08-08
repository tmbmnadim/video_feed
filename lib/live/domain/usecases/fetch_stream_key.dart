import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class FetchStreamKey {
  final LiveRepository _repository;

  FetchStreamKey(this._repository);

  Future<LiveStreamDetails> call({
    required String title,
    required String caption,
    required List<String> hashtags,
    required int width,
    required int height,
  }) {
    return _repository.startLiveStream(
      title: title,
      caption: caption,
      hashtags: hashtags,
      width: width,
      height: height,
    );
  }
}
