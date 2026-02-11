import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/presentation/common/widgets/empty_widget.dart';
import 'package:flutter_feed_app/features/feed/presentation/common/feed_constants.dart';

void main() {
  group('EmptyWidget', () {
    testWidgets('displays empty state message', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EmptyWidget(onRefresh: () {}),
          ),
        ),
      );

      expect(find.text(FeedStrings.emptyTitle), findsOneWidget);
      expect(find.text(FeedStrings.emptySubtitle), findsOneWidget);
      expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    });

    testWidgets('displays refresh button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EmptyWidget(onRefresh: () {}),
          ),
        ),
      );

      expect(find.text(FeedStrings.refresh), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('calls onRefresh when button is tapped', (tester) async {
      bool refreshCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EmptyWidget(
              onRefresh: () => refreshCalled = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      expect(refreshCalled, true);
    });
  });
}
