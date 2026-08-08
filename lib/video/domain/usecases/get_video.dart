import 'package:video/video/domain/entities/feed_video_details.dart';
import 'package:video/video/domain/repositories/video_repository.dart';

class GetVideo {
  final VideoRepository _repository;

  GetVideo(this._repository);

  Future<FeedVideoDetails> call(String videoId) => _repository.getVideo(videoId);
}
