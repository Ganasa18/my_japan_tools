class AIException implements Exception {
  final String message;
  const AIException(this.message);

  @override
  String toString() => 'AIException: $message';
}

class NetworkException implements Exception {
  final String message;
  final int? statusCode;
  const NetworkException(this.message, {this.statusCode});

  @override
  String toString() => 'NetworkException: $message (Status: $statusCode)';
}
