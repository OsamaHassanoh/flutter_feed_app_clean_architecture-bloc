// Data Layer - Remote Data Source

import 'dart:convert';
import 'dart:developer' as dev;
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_service.dart';
import '../models/feed_response_dto.dart';

/// Feed Remote Data Source Abstract Interface
abstract class FeedRemoteDataSource {
  Future<FeedResponseDTO> fetchFeeds();
}

/// Implementation of Feed Remote Data Source
class FeedRemoteDataSourceImpl implements FeedRemoteDataSource {
  final NetworkService networkService;

  const FeedRemoteDataSourceImpl(this.networkService);

  @override
  Future<FeedResponseDTO> fetchFeeds() async {
    try {
      final response = await networkService.get(
        ApiEndpoints.fetchFeeds,
      );

      dynamic responseData = response.data;

      dev.log(
        'Response data type: ${responseData.runtimeType}',
        name: 'FeedRemoteDataSource',
      );

      // If response is a String, parse it manually
      if (responseData is String) {
        try {
          responseData = jsonDecode(responseData);
        } on FormatException catch (e) {
          throw ServerException(
            message: 'Invalid JSON response: ${e.message}',
            cause: e,
          );
        }
      }

      // Now it should be a Map
      if (responseData is Map<String, dynamic>) {
        return FeedResponseDTO.fromJson(responseData);
      }

      throw ServerException(
        message: 'Invalid response format: expected Map but got ${responseData.runtimeType}',
      );
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e, stackTrace) {
      dev.log(
        'Error in fetchFeeds: $e',
        name: 'FeedRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );

      throw ServerException(
        message: 'Failed to fetch feeds: ${e.runtimeType}',
        cause: e,
      );
    }
  }
}
