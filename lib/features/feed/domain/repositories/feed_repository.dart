// Domain Layer - Repository Protocol (Abstract)
// Defines contract for data access

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/feed_section_entity.dart';

/// Feed Repository Abstract Interface
/// This is the contract that Data layer must implement
abstract class FeedRepository {
  /// Fetches all feed sections
  /// Returns Either<Failure, List<FeedSectionEntity>>
  /// Left = Failure, Right = Success
  Future<Either<Failure, List<FeedSectionEntity>>> fetchFeeds();
}
