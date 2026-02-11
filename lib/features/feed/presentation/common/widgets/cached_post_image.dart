import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CachedPostImage extends StatelessWidget {
  final String imageUrl;
  final double aspectRatio;
  final BoxFit fit;

  const CachedPostImage({
    super.key,
    required this.imageUrl,
    this.aspectRatio = 1.0,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: fit,
        placeholder: (context, url) => Container(
          color: Colors.grey.shade200,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: Colors.grey.shade200,
          child: const Icon(Icons.error),
        ),
      ),
    );
  }
}
