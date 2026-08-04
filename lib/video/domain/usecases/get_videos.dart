import 'package:video/video/domain/entities/feed_video_details.dart';
import 'package:video/video/domain/repositories/video_repository.dart';

class GetVideos {
  final VideoRepository _repository;

  GetVideos(this._repository);

  Future<List<FeedVideoDetails>> call({bool? isLive, int? limit, int? offset}) {
    return _repository.getVideos(isLive: isLive, limit: limit, offset: offset);
  }
}
