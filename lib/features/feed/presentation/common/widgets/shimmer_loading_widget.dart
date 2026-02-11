// Presentation Layer - Shimmer/Skeleton Loading Widget

import 'package:flutter/material.dart';
import '../feed_constants.dart';

class ShimmerLoadingWidget extends StatefulWidget {
  const ShimmerLoadingWidget({super.key});

  @override
  State<ShimmerLoadingWidget> createState() => _ShimmerLoadingWidgetState();
}

class _ShimmerLoadingWidgetState extends State<ShimmerLoadingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: FeedDimens.spacingSm),
          itemCount: 3,
          itemBuilder: (context, index) {
            return _buildSkeletonCard(_animation.value);
          },
        );
      },
    );
  }

  Widget _buildSkeletonCard(double opacity) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: FeedDimens.cardHorizontalMargin,
        vertical: FeedDimens.cardVerticalMargin,
      ),
      elevation: FeedDimens.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FeedDimens.cardBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(FeedDimens.spacingLg),
            child: Row(
              children: [
                _shimmerBox(40, 40, opacity, isCircle: true),
                const SizedBox(width: FeedDimens.spacingMd),
                _shimmerBox(120, 14, opacity),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: 1,
            child: _shimmerBox(double.infinity, double.infinity, opacity),
          ),
          Padding(
            padding: const EdgeInsets.all(FeedDimens.spacingLg),
            child: Row(
              children: [
                _shimmerBox(60, 14, opacity),
                const SizedBox(width: FeedDimens.spacingLg),
                _shimmerBox(60, 14, opacity),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: FeedDimens.spacingLg,
            ),
            child: _shimmerBox(200, 14, opacity),
          ),
          const SizedBox(height: FeedDimens.spacingLg),
        ],
      ),
    );
  }

  Widget _shimmerBox(
    double width,
    double height,
    double opacity, {
    bool isCircle = false,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300.withOpacity(opacity),
        borderRadius: isCircle ? null : BorderRadius.circular(4),
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      ),
    );
  }
}
