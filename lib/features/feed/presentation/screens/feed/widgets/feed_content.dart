import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../bloc/feed_bloc.dart';
import '../../../bloc/feed_event.dart';
import '../../../bloc/feed_state.dart';
import '../../../common/feed_constants.dart';
import 'feed_post_card.dart';

class FeedContent extends StatelessWidget {
  final FeedLoadedState state;

  const FeedContent({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSectionSelector(context),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => _handleRefresh(context),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                vertical: FeedDimens.spacingSm,
              ),
              itemCount: state.selectedSection.posts.length,
              itemBuilder: (context, index) {
                final post = state.selectedSection.posts[index];
                return FeedPostCard(post: post);
              },
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _handleRefresh(BuildContext context) {
    final bloc = context.read<FeedBloc>();
    final completer = Completer<void>();

    late final StreamSubscription<FeedState> subscription;
    subscription = bloc.stream.listen((state) {
      if (state is FeedLoadedState ||
          state is FeedErrorState ||
          state is FeedEmptyState) {
        if (!completer.isCompleted) {
          completer.complete();
        }
        subscription.cancel();
      }
    });

    bloc.add(const RefreshFeedsEvent());

    return completer.future.timeout(
      const Duration(seconds: 15),
      onTimeout: () {
        subscription.cancel();
      },
    );
  }

  Widget _buildSectionSelector(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Container(
      height: FeedDimens.sectionSelectorHeight,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(FeedDimens.opacityShadow),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: FeedDimens.spacingLg,
        ),
        itemCount: state.feeds.length,
        itemBuilder: (context, index) {
          final section = state.feeds[index];
          final isSelected = index == state.selectedSectionIndex;

          return GestureDetector(
            onTap: () {
              context.read<FeedBloc>().add(SelectSectionEvent(index));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: FeedDimens.spacingLg,
                vertical: FeedDimens.spacingMd,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? primaryColor : Colors.transparent,
                    width: FeedDimens.sectionBorderWidth,
                  ),
                ),
              ),
              child: Text(
                section.title,
                style: TextStyle(
                  fontSize: FeedDimens.fontSizeTitle,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? primaryColor
                      : theme.colorScheme.onSurface
                          .withOpacity(FeedDimens.opacitySecondary),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
