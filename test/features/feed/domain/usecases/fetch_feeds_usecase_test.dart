import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_feed_app/core/error/failures.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/feed_section_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/repositories/feed_repository.dart';
import 'package:flutter_feed_app/features/feed/domain/usecases/fetch_feeds_usecase.dart';

class MockFeedRepository extends Mock implements FeedRepository {}

void main() {
  late FetchFeedsUseCase useCase;
  late MockFeedRepository mockRepository;

  setUp(() {
    mockRepository = MockFeedRepository();
    useCase = FetchFeedsUseCase(mockRepository);
  });

  final testSections = [
    FeedSectionEntity(id: 's1', title: 'Discover', posts: []),
    FeedSectionEntity(id: 's2', title: 'Trending', posts: []),
  ];

  test('returns feed sections from repository on success', () async {
    when(() => mockRepository.fetchFeeds())
        .thenAnswer((_) async => Right(testSections));

    final result = await useCase.execute();

    expect(result, Right(testSections));
    verify(() => mockRepository.fetchFeeds()).called(1);
  });

  test('returns failure from repository on error', () async {
    const failure = ServerFailure(message: 'Error');
    when(() => mockRepository.fetchFeeds())
        .thenAnswer((_) async => const Left(failure));

    final result = await useCase.execute();

    expect(result, const Left(failure));
    verify(() => mockRepository.fetchFeeds()).called(1);
  });
}
