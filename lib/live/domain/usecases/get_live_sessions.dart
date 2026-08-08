import 'package:video/live/domain/entities/live_stream_details.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class GetLiveSessions {
  final LiveRepository _repository;

  GetLiveSessions(this._repository);

  Future<List<LiveStreamDetails>> call({String? status}) =>
      _repository.getLiveSessions(status: status);
}
