import 'package:video/video/data/datasources/video_remote_data_source.dart';
import 'package:video/video/domain/entities/feed_video_details.dart';
import 'package:video/video/domain/repositories/video_repository.dart';

class VideoRepositoryImpl implements VideoRepository {
  final VideoRemoteDataSource _remoteDataSource;

  VideoRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<FeedVideoDetails>> getVideos({bool? isLive, int? limit, int? offset}) {
    return _remoteDataSource.getVideos(isLive: isLive, limit: limit, offset: offset);
  }

  @override
  Future<FeedVideoDetails> getVideo(String videoId) {
    return _remoteDataSource.getVideo(videoId);
  }
}
