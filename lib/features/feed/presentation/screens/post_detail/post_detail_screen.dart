// Presentation Layer - Post Detail Screen

import 'package:flutter/material.dart';
import '../../../../../core/utils/date_formatter.dart';
import '../../../domain/entities/post_entity.dart';
import '../../common/feed_constants.dart';
import '../../common/widgets/cached_post_image.dart';
import '../../common/widgets/post_actions_row.dart';
import '../../common/widgets/post_caption.dart';
import '../../common/widgets/user_avatar.dart';

class PostDetailScreen extends StatelessWidget {
  final PostEntity post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context)
        .colorScheme
        .onSurface
        .withOpacity(FeedDimens.opacitySecondary);

    return Scaffold(
      appBar: AppBar(
        title: Text(post.user.username),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedPostImage(imageUrl: post.imageUrl),
            Padding(
              padding: const EdgeInsets.all(FeedDimens.spacingLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      UserAvatar(
                        imageUrl: post.user.profileImageUrl,
                        radius: FeedDimens.avatarRadiusLarge,
                      ),
                      const SizedBox(width: FeedDimens.spacingMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              post.user.username,
                              style: const TextStyle(
                                fontSize: FeedDimens.fontSizeTitle,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              DateFormatter.formatDate(post.createdAt),
                              style: TextStyle(
                                fontSize: FeedDimens.fontSizeCaption,
                                color: secondaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: FeedDimens.spacingLg),
                  PostActionsRow(
                    likesCount: post.likesCount,
                    commentsCount: post.commentsCount,
                    isLiked: post.isLiked,
                    showLabels: true,
                  ),
                  const SizedBox(height: FeedDimens.spacingLg),
                  const Divider(),
                  const SizedBox(height: FeedDimens.spacingLg),
                  PostCaption(
                    username: post.user.username,
                    caption: post.caption,
                    fontSize: FeedDimens.fontSizeSubhead,
                    lineHeight: 1.5,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
