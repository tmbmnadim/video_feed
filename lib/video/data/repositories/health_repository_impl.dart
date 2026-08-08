import 'package:video/video/data/datasources/health_remote_data_source.dart';
import 'package:video/video/domain/entities/health_status.dart';
import 'package:video/video/domain/repositories/health_repository.dart';

class HealthRepositoryImpl implements HealthRepository {
  final HealthRemoteDataSource _remoteDataSource;

  HealthRepositoryImpl(this._remoteDataSource);

  @override
  Future<HealthStatus> checkHealth() => _remoteDataSource.checkHealth();
}
