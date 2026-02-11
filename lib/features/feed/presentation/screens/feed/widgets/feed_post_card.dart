// Presentation Layer - Feed Post Card Widget

import 'package:flutter/material.dart';
import '../../../../../../core/utils/date_formatter.dart';
import '../../../../domain/entities/post_entity.dart';
import '../../../common/feed_constants.dart';
import '../../../common/widgets/cached_post_image.dart';
import '../../../common/widgets/post_actions_row.dart';
import '../../../common/widgets/post_caption.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../post_detail/post_detail_screen.dart';

class FeedPostCard extends StatelessWidget {
  final PostEntity post;

  const FeedPostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: FeedDimens.cardHorizontalMargin,
        vertical: FeedDimens.cardVerticalMargin,
      ),
      elevation: FeedDimens.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FeedDimens.cardBorderRadius),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostDetailScreen(post: post),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserHeader(),
            CachedPostImage(imageUrl: post.imageUrl),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FeedDimens.spacingLg,
                vertical: FeedDimens.spacingSm,
              ),
              child: PostActionsRow(
                likesCount: post.likesCount,
                commentsCount: post.commentsCount,
                isLiked: post.isLiked,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FeedDimens.spacingLg,
              ),
              child: PostCaption(
                username: post.user.username,
                caption: post.caption,
                maxLines: 2,
              ),
            ),
            _buildTimestamp(context),
            const SizedBox(height: FeedDimens.spacingSm),
          ],
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: FeedDimens.spacingLg,
        vertical: FeedDimens.spacingSm,
      ),
      leading: UserAvatar(imageUrl: post.user.profileImageUrl),
      title: Text(
        post.user.username,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: FeedDimens.fontSizeSubhead,
        ),
      ),
      trailing: const Icon(Icons.more_vert),
    );
  }

  Widget _buildTimestamp(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FeedDimens.spacingLg,
        vertical: FeedDimens.spacingXs,
      ),
      child: Text(
        DateFormatter.timeAgo(post.createdAt),
        style: TextStyle(
          fontSize: FeedDimens.fontSizeCaption,
          color: Theme.of(context)
              .colorScheme
              .onSurface
              .withOpacity(FeedDimens.opacityCaption),
        ),
      ),
    );
  }
}
