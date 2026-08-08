import 'package:video/core/network/api_client.dart';
import 'package:video/video/data/models/health_status_model.dart';

abstract class HealthRemoteDataSource {
  Future<HealthStatusModel> checkHealth();
}

class HealthRemoteDataSourceImpl implements HealthRemoteDataSource {
  final ApiClient _client;

  HealthRemoteDataSourceImpl({ApiClient? client}) : _client = client ?? ApiClient();

  @override
  Future<HealthStatusModel> checkHealth() async {
    final json = await _client.get('/health');
    return HealthStatusModel.fromJson(json as Map<String, dynamic>);
  }
}
