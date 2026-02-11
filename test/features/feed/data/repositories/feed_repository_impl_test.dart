import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_feed_app/core/error/exceptions.dart';
import 'package:flutter_feed_app/core/error/failures.dart';
import 'package:flutter_feed_app/features/feed/data/datasources/feed_remote_datasource.dart';
import 'package:flutter_feed_app/features/feed/data/models/feed_response_dto.dart';
import 'package:flutter_feed_app/features/feed/data/models/feed_section_dto.dart';
import 'package:flutter_feed_app/features/feed/data/models/post_dto.dart';
import 'package:flutter_feed_app/features/feed/data/models/user_dto.dart';
import 'package:flutter_feed_app/features/feed/data/repositories/feed_repository_impl.dart';

class MockFeedRemoteDataSource extends Mock implements FeedRemoteDataSource {}

void main() {
  late FeedRepositoryImpl repository;
  late MockFeedRemoteDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockFeedRemoteDataSource();
    repository = FeedRepositoryImpl(mockDataSource);
  });

  const testUserDto = UserDTO(
    id: 'u1',
    username: 'testuser',
    profileImageUrl: 'https://example.com/avatar.jpg',
  );

  const testPostDto = PostDTO(
    id: 'p1',
    user: testUserDto,
    imageUrl: 'https://example.com/image.jpg',
    caption: 'Test',
    likesCount: 5,
    commentsCount: 2,
    isLiked: false,
    createdAt: '2024-01-01T00:00:00Z',
  );

  const testSectionDto = FeedSectionDTO(
    id: 's1',
    title: 'Discover',
    posts: [testPostDto],
  );

  const testFeedResponse = FeedResponseDTO(data: [testSectionDto]);

  group('fetchFeeds', () {
    test('returns Right with feed sections on success', () async {
      when(() => mockDataSource.fetchFeeds())
          .thenAnswer((_) async => testFeedResponse);

      final result = await repository.fetchFeeds();

      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not be failure'),
        (feeds) {
          expect(feeds.length, 1);
          expect(feeds[0].id, 's1');
          expect(feeds[0].title, 'Discover');
          expect(feeds[0].posts.length, 1);
          expect(feeds[0].posts[0].id, 'p1');
        },
      );
      verify(() => mockDataSource.fetchFeeds()).called(1);
    });

    test('returns Left with ServerFailure on ServerException', () async {
      when(() => mockDataSource.fetchFeeds())
          .thenThrow(ServerException(message: 'Server error', statusCode: 500));

      final result = await repository.fetchFeeds();

      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<ServerFailure>());
          expect(failure.message, 'Server error');
          expect((failure as ServerFailure).statusCode, 500);
        },
        (_) => fail('Should not be success'),
      );
    });

    test('returns Left with NetworkFailure on NetworkException', () async {
      when(() => mockDataSource.fetchFeeds())
          .thenThrow(NetworkException('No connection'));

      final result = await repository.fetchFeeds();

      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<NetworkFailure>());
          expect(failure.message, 'No connection');
        },
        (_) => fail('Should not be success'),
      );
    });

    test('returns Left with UnknownFailure on unexpected exception', () async {
      when(() => mockDataSource.fetchFeeds())
          .thenThrow(Exception('Unexpected'));

      final result = await repository.fetchFeeds();

      expect(result, isA<Left>());
      result.fold(
        (failure) => expect(failure, isA<UnknownFailure>()),
        (_) => fail('Should not be success'),
      );
    });
  });
}
