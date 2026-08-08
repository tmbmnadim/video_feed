import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class ConfirmLiveSession {
  final LiveRepository _repository;

  ConfirmLiveSession(this._repository);

  Future<LiveStreamDetails> call(String videoId) => _repository.confirmLiveSession(videoId);
}
