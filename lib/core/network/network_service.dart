// Core Layer - Network Service

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../error/exceptions.dart';
import 'api_endpoints.dart';

/// HTTP status code constants
class HttpStatus {
  const HttpStatus._();
  static const int ok = 200;
  static const int multipleChoices = 300;
  static const int badRequest = 400;
  static const int internalServerError = 500;
}

/// Network Service
/// Handles all HTTP requests with retry logic and error handling
class NetworkService {
  late final Dio _dio;
  static const int _maxRetries = 3;
  static const Duration _baseRetryDelay = Duration(milliseconds: 500);

  NetworkService({Dio? dio}) {
    _dio = dio ??
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'User-Agent': 'Flutter-App',
            },
          ),
        );

    if (dio == null && kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
        ),
      );
    }
  }

  /// GET request with retry logic
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _performRequestWithRetry(
      () => _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      ),
      isIdempotent: true,
    );
  }

  /// POST request — no automatic retry (non-idempotent)
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _performRequestWithRetry(
      () => _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
      isIdempotent: false,
    );
  }

  /// Performs request with automatic retry on failure using exponential backoff.
  /// Only retries idempotent requests (GET). POST requests are not retried.
  Future<Response> _performRequestWithRetry(
    Future<Response> Function() request, {
    required bool isIdempotent,
  }) async {
    final maxAttempts = isIdempotent ? _maxRetries : 1;
    int attempts = 0;

    while (attempts < maxAttempts) {
      try {
        final response = await request();
        return _processResponse(response);
      } on DioException catch (e) {
        attempts++;

        final statusCode = e.response?.statusCode;
        if (statusCode != null &&
            statusCode >= HttpStatus.badRequest &&
            statusCode < HttpStatus.internalServerError) {
          throw _handleDioError(e);
        }

        if (attempts == maxAttempts) {
          throw _handleDioError(e);
        }

        await Future.delayed(_baseRetryDelay * (1 << (attempts - 1)));
      }
    }

    throw ServerException(message: 'Failed after $maxAttempts attempts');
  }

  /// Process successful response
  Response _processResponse(Response response) {
    if (response.statusCode != null &&
        response.statusCode! >= HttpStatus.ok &&
        response.statusCode! < HttpStatus.multipleChoices) {
      return response;
    } else {
      throw ServerException(
        message: 'Server error',
        statusCode: response.statusCode,
      );
    }
  }

  /// Handle Dio errors with safe data access
  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException('Connection timeout', error);

      case DioExceptionType.badResponse:
        final data = error.response?.data;
        String message = 'Server error';
        if (data is Map<String, dynamic>) {
          final msg = data['message'];
          if (msg is String && msg.isNotEmpty) {
            message = msg;
          }
        }
        return ServerException(
          message: message,
          statusCode: error.response?.statusCode,
          cause: error,
        );

      case DioExceptionType.cancel:
        return ServerException(message: 'Request cancelled', cause: error);

      case DioExceptionType.connectionError:
        return NetworkException('No internet connection', error);

      case DioExceptionType.badCertificate:
        return NetworkException('SSL Certificate error', error);

      default:
        return ServerException(
          message: 'Unknown error occurred',
          cause: error,
        );
    }
  }
}
