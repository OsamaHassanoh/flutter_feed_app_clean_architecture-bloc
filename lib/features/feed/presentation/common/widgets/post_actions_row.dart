import 'package:flutter/material.dart';
import '../feed_constants.dart';

class PostActionsRow extends StatelessWidget {
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool showLabels;

  const PostActionsRow({
    super.key,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    this.showLabels = false,
  });

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context)
        .colorScheme
        .onSurface
        .withOpacity(FeedDimens.opacitySecondary);

    return Row(
      children: [
        Icon(
          isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? Colors.red : secondaryColor,
          size: FeedDimens.actionIconSize,
        ),
        const SizedBox(width: FeedDimens.spacingXs),
        Text(
          showLabels ? '$likesCount ${FeedStrings.likes}' : '$likesCount',
          style: TextStyle(
            fontSize: showLabels
                ? FeedDimens.fontSizeTitle
                : FeedDimens.fontSizeBody,
            color: showLabels ? null : secondaryColor,
            fontWeight: showLabels ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        SizedBox(width: showLabels ? FeedDimens.spacingXl : FeedDimens.spacingLg),
        Icon(
          Icons.comment_outlined,
          color: secondaryColor,
          size: FeedDimens.actionIconSize,
        ),
        const SizedBox(width: FeedDimens.spacingXs),
        Text(
          showLabels
              ? '$commentsCount ${FeedStrings.comments}'
              : '$commentsCount',
          style: TextStyle(
            fontSize: showLabels
                ? FeedDimens.fontSizeTitle
                : FeedDimens.fontSizeBody,
            color: secondaryColor,
            fontWeight: showLabels ? null : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
