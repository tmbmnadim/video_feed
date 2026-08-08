import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class EndLiveSession {
  final LiveRepository _repository;

  EndLiveSession(this._repository);

  Future<LiveStreamDetails> call(String videoId) => _repository.endLiveSession(videoId);
}
