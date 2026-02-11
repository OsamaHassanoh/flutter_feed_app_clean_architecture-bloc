import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../feed_constants.dart';

class UserAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;

  const UserAvatar({
    super.key,
    required this.imageUrl,
    this.radius = FeedDimens.avatarRadiusSmall,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: CachedNetworkImageProvider(imageUrl),
    );
  }
}
