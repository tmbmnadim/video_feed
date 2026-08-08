import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class GetLiveSession {
  final LiveRepository _repository;

  GetLiveSession(this._repository);

  Future<LiveStreamDetails> call(String videoId) => _repository.getLiveSession(videoId);
}
