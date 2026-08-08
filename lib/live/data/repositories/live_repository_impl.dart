import 'package:video/live/data/datasources/live_remote_data_source.dart';
import 'package:video/live/domain/entities/live_status_event.dart';
import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class LiveRepositoryImpl implements LiveRepository {
  final LiveRemoteDataSource _remoteDataSource;

  LiveRepositoryImpl(this._remoteDataSource);

  @override
  Future<LiveStreamDetails> startLiveStream({
    required String title,
    required String caption,
    required List<String> hashtags,
    required int width,
    required int height,
  }) {
    return _remoteDataSource.startLiveStream(
      title: title,
      caption: caption,
      hashtags: hashtags,
      width: width,
      height: height,
    );
  }

  @override
  Future<LiveStreamDetails> confirmLiveSession(String videoId) {
    return _remoteDataSource.confirmLiveSession(videoId);
  }

  @override
  Future<LiveStreamDetails> endLiveSession(String videoId) {
    return _remoteDataSource.endLiveSession(videoId);
  }

  @override
  Future<LiveStreamDetails> getLiveSession(String videoId) {
    return _remoteDataSource.getLiveSession(videoId);
  }

  @override
  Future<List<LiveStreamDetails>> getLiveSessions({String? status}) {
    return _remoteDataSource.getLiveSessions(status: status);
  }

  @override
  Stream<LiveStatusEvent> watchLiveStatus() {
    return _remoteDataSource.watchLiveStatus();
  }
}
