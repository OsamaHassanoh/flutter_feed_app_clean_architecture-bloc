import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_feed_app/core/error/failures.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/feed_section_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/post_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/user_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/usecases/fetch_feeds_usecase.dart';
import 'package:flutter_feed_app/features/feed/presentation/bloc/feed_bloc.dart';
import 'package:flutter_feed_app/features/feed/presentation/bloc/feed_event.dart';
import 'package:flutter_feed_app/features/feed/presentation/bloc/feed_state.dart';

class MockFetchFeedsUseCase extends Mock implements FetchFeedsUseCase {}

void main() {
  late FeedBloc bloc;
  late MockFetchFeedsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockFetchFeedsUseCase();
    bloc = FeedBloc(mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  const testUser = UserEntity(
    id: 'u1',
    username: 'testuser',
    profileImageUrl: 'https://example.com/avatar.jpg',
  );

  final testPost = PostEntity(
    id: 'p1',
    user: testUser,
    imageUrl: 'https://example.com/image.jpg',
    caption: 'Test',
    likesCount: 5,
    commentsCount: 2,
    isLiked: false,
    createdAt: DateTime(2024, 1, 1),
  );

  final testSections = [
    FeedSectionEntity(id: 's1', title: 'Discover', posts: [testPost]),
    FeedSectionEntity(id: 's2', title: 'Trending', posts: [testPost]),
  ];

  test('initial state is FeedInitialState', () {
    expect(bloc.state, const FeedInitialState());
  });

  group('LoadFeedsEvent', () {
    blocTest<FeedBloc, FeedState>(
      'emits [FeedLoadingState, FeedLoadedState] on success',
      build: () {
        when(() => mockUseCase.execute())
            .thenAnswer((_) async => Right(testSections));
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadFeedsEvent()),
      expect: () => [
        const FeedLoadingState(),
        FeedLoadedState(feeds: testSections),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'emits [FeedLoadingState, FeedErrorState] with user-friendly message on ServerFailure',
      build: () {
        when(() => mockUseCase.execute()).thenAnswer(
          (_) async => const Left(
            ServerFailure(message: 'Server error'),
          ),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadFeedsEvent()),
      expect: () => [
        const FeedLoadingState(),
        const FeedErrorState(
          'Unable to load data from server. Please try again later.',
        ),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'emits [FeedLoadingState, FeedEmptyState] when feeds are empty',
      build: () {
        when(() => mockUseCase.execute())
            .thenAnswer((_) async => const Right([]));
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadFeedsEvent()),
      expect: () => [
        const FeedLoadingState(),
        const FeedEmptyState(),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'emits user-friendly message for NetworkFailure',
      build: () {
        when(() => mockUseCase.execute()).thenAnswer(
          (_) async => const Left(NetworkFailure()),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const LoadFeedsEvent()),
      expect: () => [
        const FeedLoadingState(),
        const FeedErrorState(
          'No internet connection. Please check your network and try again.',
        ),
      ],
    );
  });

  group('RefreshFeedsEvent', () {
    blocTest<FeedBloc, FeedState>(
      'emits updated FeedLoadedState on success',
      build: () {
        when(() => mockUseCase.execute())
            .thenAnswer((_) async => Right(testSections));
        return bloc;
      },
      seed: () => FeedLoadedState(feeds: testSections),
      act: (bloc) => bloc.add(const RefreshFeedsEvent()),
      expect: () => [
        FeedLoadedState(feeds: testSections),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'preserves selected section index on refresh',
      build: () {
        when(() => mockUseCase.execute())
            .thenAnswer((_) async => Right(testSections));
        return bloc;
      },
      seed: () => FeedLoadedState(feeds: testSections, selectedSectionIndex: 1),
      act: (bloc) => bloc.add(const RefreshFeedsEvent()),
      expect: () => [
        FeedLoadedState(feeds: testSections, selectedSectionIndex: 1),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'keeps current data when refresh fails',
      build: () {
        when(() => mockUseCase.execute()).thenAnswer(
          (_) async => const Left(ServerFailure(message: 'Error')),
        );
        return bloc;
      },
      seed: () => FeedLoadedState(feeds: testSections),
      act: (bloc) => bloc.add(const RefreshFeedsEvent()),
      expect: () => [
        isA<FeedLoadedState>()
            .having((s) => s.feeds, 'feeds', testSections)
            .having((s) => s.refreshError, 'refreshError', isNotNull),
      ],
    );
  });

  group('SelectSectionEvent', () {
    blocTest<FeedBloc, FeedState>(
      'updates selected section index',
      build: () => bloc,
      seed: () => FeedLoadedState(feeds: testSections),
      act: (bloc) => bloc.add(const SelectSectionEvent(1)),
      expect: () => [
        FeedLoadedState(feeds: testSections, selectedSectionIndex: 1),
      ],
    );

    blocTest<FeedBloc, FeedState>(
      'ignores invalid negative index',
      build: () => bloc,
      seed: () => FeedLoadedState(feeds: testSections),
      act: (bloc) => bloc.add(const SelectSectionEvent(-1)),
      expect: () => [],
    );

    blocTest<FeedBloc, FeedState>(
      'ignores out-of-bounds index',
      build: () => bloc,
      seed: () => FeedLoadedState(feeds: testSections),
      act: (bloc) => bloc.add(const SelectSectionEvent(99)),
      expect: () => [],
    );

    blocTest<FeedBloc, FeedState>(
      'ignores event when state is not FeedLoadedState',
      build: () => bloc,
      act: (bloc) => bloc.add(const SelectSectionEvent(0)),
      expect: () => [],
    );
  });
}
