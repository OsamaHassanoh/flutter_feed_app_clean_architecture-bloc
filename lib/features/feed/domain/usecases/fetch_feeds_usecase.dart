import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/feed_section_entity.dart';
import '../repositories/feed_repository.dart';

class FetchFeedsUseCase {
  final FeedRepository repository;

  FetchFeedsUseCase(this.repository);

  Future<Either<Failure, List<FeedSectionEntity>>> execute() async {
    return await repository.fetchFeeds();
  }
}