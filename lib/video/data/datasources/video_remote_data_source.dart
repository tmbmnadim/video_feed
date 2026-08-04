import 'package:video/core/network/api_client.dart';
import 'package:video/video/data/models/feed_video_model.dart';

abstract class VideoRemoteDataSource {
  Future<List<FeedVideoModel>> getVideos({bool? isLive, int? limit, int? offset});

  Future<FeedVideoModel> getVideo(String videoId);
}

class VideoRemoteDataSourceImpl implements VideoRemoteDataSource {
  final ApiClient _client;

  VideoRemoteDataSourceImpl({ApiClient? client}) : _client = client ?? ApiClient();

  @override
  Future<List<FeedVideoModel>> getVideos({bool? isLive, int? limit, int? offset}) async {
    final json = await _client.get(
      '/videos',
      queryParameters: {
        if (isLive != null) 'is_live': isLive,
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      },
    );
    return (json as List).map((e) => FeedVideoModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<FeedVideoModel> getVideo(String videoId) async {
    final json = await _client.get('/videos/$videoId');
    return FeedVideoModel.fromJson(json as Map<String, dynamic>);
  }
}
