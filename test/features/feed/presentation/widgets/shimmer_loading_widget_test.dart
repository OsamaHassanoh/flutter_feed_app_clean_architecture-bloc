import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/presentation/common/widgets/shimmer_loading_widget.dart';

void main() {
  group('ShimmerLoadingWidget', () {
    testWidgets('renders skeleton cards', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerLoadingWidget(),
          ),
        ),
      );

      // Should render 3 skeleton cards
      expect(find.byType(Card), findsNWidgets(3));
    });

    testWidgets('contains AspectRatio for image skeleton', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerLoadingWidget(),
          ),
        ),
      );

      // Each card has an AspectRatio for the image placeholder
      expect(find.byType(AspectRatio), findsNWidgets(3));
    });

    testWidgets('disposes animation controller properly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShimmerLoadingWidget(),
          ),
        ),
      );

      // Pump a few frames to verify animation runs
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Remove widget - should not throw
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: SizedBox.shrink()),
        ),
      );
    });
  });
}
