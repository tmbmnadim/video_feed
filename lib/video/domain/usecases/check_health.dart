import 'package:video/video/domain/entities/health_status.dart';
import 'package:video/video/domain/repositories/health_repository.dart';

class CheckHealth {
  final HealthRepository _repository;

  CheckHealth(this._repository);

  Future<HealthStatus> call() => _repository.checkHealth();
}
