import 'package:video/video/domain/entities/health_status.dart';

class HealthStatusModel extends HealthStatus {
  const HealthStatusModel({required super.status});

  factory HealthStatusModel.fromJson(Map<String, dynamic> json) {
    return HealthStatusModel(status: json['status'] as String);
  }
}
