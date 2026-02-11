// Core Layer - Exceptions

/// Server Exception - thrown when API call fails
class ServerException implements Exception {
  final String message;
  final int? statusCode;
  final Object? cause;

  ServerException({
    required this.message,
    this.statusCode,
    this.cause,
  });

  @override
  String toString() => 'ServerException: $message (Status: $statusCode)';
}

/// Network Exception - thrown when no internet connection
class NetworkException implements Exception {
  final String message;
  final Object? cause;

  NetworkException([this.message = 'No internet connection', this.cause]);

  @override
  String toString() => 'NetworkException: $message';
}

/// Cache Exception - thrown when cache operation fails
class CacheException implements Exception {
  final String message;
  final Object? cause;

  CacheException([this.message = 'Cache error', this.cause]);

  @override
  String toString() => 'CacheException: $message';
}
