class HealthStatus {
  final String status;

  const HealthStatus({required this.status});

  bool get isOk => status == 'ok';
}
