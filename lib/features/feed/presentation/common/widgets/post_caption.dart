import 'package:flutter/material.dart';
import '../feed_constants.dart';

class PostCaption extends StatelessWidget {
  final String username;
  final String caption;
  final int? maxLines;
  final double fontSize;
  final double? lineHeight;

  const PostCaption({
    super.key,
    required this.username,
    required this.caption,
    this.maxLines,
    this.fontSize = FeedDimens.fontSizeBody,
    this.lineHeight,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return RichText(
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : TextOverflow.clip,
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          color: textColor,
          height: lineHeight,
        ),
        children: [
          TextSpan(
            text: '$username ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          TextSpan(text: caption),
        ],
      ),
    );
  }
}
