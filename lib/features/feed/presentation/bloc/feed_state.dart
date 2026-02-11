import 'package:equatable/equatable.dart';
import '../../domain/entities/feed_section_entity.dart';

abstract class FeedState extends Equatable {
  const FeedState();

  @override
  List<Object?> get props => [];
}

class FeedInitialState extends FeedState {
  const FeedInitialState();
}

class FeedLoadingState extends FeedState {
  const FeedLoadingState();
}

class FeedEmptyState extends FeedState {
  const FeedEmptyState();
}

class FeedLoadedState extends FeedState {
  final List<FeedSectionEntity> feeds;
  final int selectedSectionIndex;
  final String? refreshError;

  const FeedLoadedState({
    required this.feeds,
    this.selectedSectionIndex = 0,
    this.refreshError,
  });

  FeedSectionEntity get selectedSection {
    assert(feeds.isNotEmpty, 'Cannot access selectedSection on empty feeds');
    if (feeds.isEmpty) {
      throw StateError('Cannot access selectedSection when feeds is empty');
    }
    final index = selectedSectionIndex.clamp(0, feeds.length - 1);
    return feeds[index];
  }

  FeedLoadedState copyWith({
    List<FeedSectionEntity>? feeds,
    int? selectedSectionIndex,
    String? refreshError,
    bool clearRefreshError = false,
  }) {
    return FeedLoadedState(
      feeds: feeds ?? this.feeds,
      selectedSectionIndex: selectedSectionIndex ?? this.selectedSectionIndex,
      refreshError: clearRefreshError ? null : (refreshError ?? this.refreshError),
    );
  }

  @override
  List<Object?> get props => [feeds, selectedSectionIndex, refreshError];
}

class FeedErrorState extends FeedState {
  final String message;

  const FeedErrorState(this.message);

  @override
  List<Object> get props => [message];
}
