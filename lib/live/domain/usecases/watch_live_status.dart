import 'package:video/live/domain/entities/live_status_event.dart';
import 'package:video/live/domain/repositories/live_repository.dart';

class WatchLiveStatus {
  final LiveRepository _repository;

  WatchLiveStatus(this._repository);

  Stream<LiveStatusEvent> call() => _repository.watchLiveStatus();
}
