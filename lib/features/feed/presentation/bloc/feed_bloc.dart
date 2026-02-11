import 'dart:developer' as dev;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/fetch_feeds_usecase.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final FetchFeedsUseCase fetchFeedsUseCase;

  FeedBloc(this.fetchFeedsUseCase) : super(const FeedInitialState()) {
    on<LoadFeedsEvent>(_onLoadFeeds);
    on<RefreshFeedsEvent>(_onRefreshFeeds);
    on<SelectSectionEvent>(_onSelectSection);
  }

  Future<void> _onLoadFeeds(
    LoadFeedsEvent event,
    Emitter<FeedState> emit,
  ) async {
    emit(const FeedLoadingState());

    final result = await fetchFeedsUseCase.execute();

    result.fold(
      (failure) => emit(FeedErrorState(failure.userMessage)),
      (feeds) {
        if (feeds.isEmpty) {
          emit(const FeedEmptyState());
        } else {
          emit(FeedLoadedState(feeds: feeds));
        }
      },
    );
  }

  Future<void> _onRefreshFeeds(
    RefreshFeedsEvent event,
    Emitter<FeedState> emit,
  ) async {
    final currentState = state;

    final result = await fetchFeedsUseCase.execute();

    result.fold(
      (failure) {
        if (currentState is FeedLoadedState) {
          // Keep data but surface error via refreshError
          emit(currentState.copyWith(
            refreshError: failure.userMessage,
            clearRefreshError: false,
          ));
        } else {
          emit(FeedErrorState(failure.userMessage));
        }
      },
      (feeds) {
        if (feeds.isEmpty) {
          emit(const FeedEmptyState());
        } else {
          final selectedIndex = currentState is FeedLoadedState
              ? currentState.selectedSectionIndex
              : 0;

          emit(FeedLoadedState(
            feeds: feeds,
            selectedSectionIndex:
                selectedIndex < feeds.length ? selectedIndex : 0,
          ));
        }
      },
    );
  }

  void _onSelectSection(
    SelectSectionEvent event,
    Emitter<FeedState> emit,
  ) {
    if (state is! FeedLoadedState) {
      dev.log(
        'SelectSectionEvent ignored: current state is ${state.runtimeType}',
        name: 'FeedBloc',
      );
      return;
    }

    final currentState = state as FeedLoadedState;

    if (event.sectionIndex < 0 ||
        event.sectionIndex >= currentState.feeds.length) {
      dev.log(
        'SelectSectionEvent ignored: index ${event.sectionIndex} out of range [0, ${currentState.feeds.length})',
        name: 'FeedBloc',
      );
      return;
    }

    emit(currentState.copyWith(
      selectedSectionIndex: event.sectionIndex,
      clearRefreshError: true,
    ));
  }
}
