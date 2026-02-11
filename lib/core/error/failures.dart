// Core Layer - Error Handling

import 'package:equatable/equatable.dart';

/// Base Failure class
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  /// User-friendly message safe to display in the UI
  String get userMessage => 'Something went wrong. Please try again.';

  @override
  List<Object?> get props => [message];
}

/// Server Failure - API errors
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({
    required String message,
    this.statusCode,
  }) : super(message);

  @override
  String get userMessage => 'Unable to load data from server. Please try again later.';

  @override
  List<Object?> get props => [message, statusCode];
}

/// Network Failure - Connection errors
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection'])
      : super(message);

  @override
  String get userMessage => 'No internet connection. Please check your network and try again.';
}

/// Cache Failure - Local storage errors
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache error']) : super(message);

  @override
  String get userMessage => 'Could not load cached data. Please refresh.';
}

/// Unknown Failure - Unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'Unknown error occurred'])
      : super(message);
}
