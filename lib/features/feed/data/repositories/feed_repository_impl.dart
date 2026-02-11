// Data Layer - Repository Implementation
// Implements Domain Repository Protocol

import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/feed_section_entity.dart';
import '../../domain/repositories/feed_repository.dart';
import '../datasources/feed_remote_datasource.dart';

/// Feed Repository Implementation
/// Single Responsibility: Data access only
/// Dependency Inversion: Implements abstract FeedRepository
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  const FeedRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<FeedSectionEntity>>> fetchFeeds() async {
    try {
      // Fetch from remote data source
      final feedResponse = await remoteDataSource.fetchFeeds();
      
      // Convert DTOs to Entities
      final entities = feedResponse.data
          .map((dto) => dto.toEntity())
          .toList();
      
      // Return success (Right)
      return Right(entities);
    } on ServerException catch (e) {
      // Return server failure (Left)
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      // Return network failure (Left)
      return Left(NetworkFailure(e.message));
    } catch (e) {
      // Return unknown failure (Left)
      return Left(UnknownFailure(e.toString()));
    }
  }
}
