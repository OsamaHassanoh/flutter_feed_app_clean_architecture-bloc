// Presentation Layer - Common Empty State Widget

import 'package:flutter/material.dart';
import '../feed_constants.dart';

class EmptyWidget extends StatelessWidget {
  final VoidCallback onRefresh;

  const EmptyWidget({
    super.key,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(FeedDimens.spacingXxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: FeedDimens.emptyIconSize,
              color: theme.colorScheme.onSurface
                  .withOpacity(FeedDimens.opacityHint),
            ),
            const SizedBox(height: FeedDimens.spacingLg),
            Text(
              FeedStrings.emptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface
                    .withOpacity(FeedDimens.opacitySecondary),
              ),
            ),
            const SizedBox(height: FeedDimens.spacingSm),
            Text(
              FeedStrings.emptySubtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface
                    .withOpacity(FeedDimens.opacityHint),
              ),
            ),
            const SizedBox(height: FeedDimens.spacingXl),
            ElevatedButton.icon(
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh),
              label: const Text(FeedStrings.refresh),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: FeedDimens.spacingXxl,
                  vertical: FeedDimens.spacingLg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
