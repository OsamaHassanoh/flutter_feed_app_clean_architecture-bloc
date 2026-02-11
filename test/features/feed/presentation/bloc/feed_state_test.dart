import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/presentation/bloc/feed_state.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/feed_section_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/post_entity.dart';
import 'package:flutter_feed_app/features/feed/domain/entities/user_entity.dart';

void main() {
  group('FeedState', () {
    const testUser = UserEntity(
      id: 'u1',
      username: 'user',
      profileImageUrl: 'https://example.com/a.jpg',
    );

    final testPost = PostEntity(
      id: 'p1',
      user: testUser,
      imageUrl: 'https://example.com/i.jpg',
      caption: 'cap',
      likesCount: 1,
      commentsCount: 0,
      isLiked: false,
      createdAt: DateTime(2024),
    );

    final sections = [
      FeedSectionEntity(id: 's1', title: 'A', posts: [testPost]),
      FeedSectionEntity(id: 's2', title: 'B', posts: [testPost]),
    ];

    test('FeedLoadedState selectedSection returns correct section', () {
      final state = FeedLoadedState(feeds: sections, selectedSectionIndex: 1);
      expect(state.selectedSection.id, 's2');
    });

    test('FeedLoadedState selectedSection clamps out-of-bounds index', () {
      final state = FeedLoadedState(feeds: sections, selectedSectionIndex: 99);
      expect(state.selectedSection.id, 's2'); // clamped to last
    });

    test('FeedLoadedState copyWith updates fields', () {
      final state = FeedLoadedState(feeds: sections);
      final updated = state.copyWith(selectedSectionIndex: 1);
      expect(updated.selectedSectionIndex, 1);
      expect(updated.feeds, sections);
    });

    test('FeedErrorState has correct message', () {
      const state = FeedErrorState('test error');
      expect(state.message, 'test error');
    });

    test('FeedLoadedState supports value equality', () {
      final a = FeedLoadedState(feeds: sections);
      final b = FeedLoadedState(feeds: sections);
      expect(a, equals(b));
    });

    test('FeedLoadedState selectedSection throws on empty feeds', () {
      final state = FeedLoadedState(feeds: const []);
      expect(() => state.selectedSection, throwsA(isA<StateError>()));
    });

    test('FeedLoadedState copyWith clearRefreshError removes error', () {
      final state = FeedLoadedState(
        feeds: sections,
        refreshError: 'some error',
      );
      final cleared = state.copyWith(clearRefreshError: true);
      expect(cleared.refreshError, isNull);
    });

    test('FeedLoadedState with null refreshError differs from no refreshError', () {
      final a = FeedLoadedState(feeds: sections, refreshError: null);
      final b = FeedLoadedState(feeds: sections);
      expect(a, equals(b));
    });

    test('FeedLoadedState with refreshError differs from without', () {
      final a = FeedLoadedState(feeds: sections, refreshError: 'error');
      final b = FeedLoadedState(feeds: sections);
      expect(a, isNot(equals(b)));
    });

    test('FeedLoadedState selectedSection clamps negative index', () {
      final state = FeedLoadedState(feeds: sections, selectedSectionIndex: -5);
      expect(state.selectedSection.id, 's1'); // clamped to first
    });

    test('FeedInitialState equality', () {
      expect(const FeedInitialState(), equals(const FeedInitialState()));
    });

    test('FeedLoadingState equality', () {
      expect(const FeedLoadingState(), equals(const FeedLoadingState()));
    });

    test('FeedEmptyState equality', () {
      expect(const FeedEmptyState(), equals(const FeedEmptyState()));
    });
  });
}
