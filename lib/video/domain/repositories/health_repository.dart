import 'package:video/video/domain/entities/health_status.dart';

abstract class HealthRepository {
  Future<HealthStatus> checkHealth();
}
