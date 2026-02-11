import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/presentation/common/widgets/post_actions_row.dart';

void main() {
  group('PostActionsRow', () {
    testWidgets('displays likes and comments counts', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostActionsRow(
              likesCount: 42,
              commentsCount: 7,
              isLiked: false,
            ),
          ),
        ),
      );

      expect(find.text('42'), findsOneWidget);
      expect(find.text('7'), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
      expect(find.byIcon(Icons.comment_outlined), findsOneWidget);
    });

    testWidgets('shows filled heart icon when liked', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostActionsRow(
              likesCount: 10,
              commentsCount: 3,
              isLiked: true,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsNothing);
    });

    testWidgets('shows labels when showLabels is true', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostActionsRow(
              likesCount: 5,
              commentsCount: 2,
              isLiked: false,
              showLabels: true,
            ),
          ),
        ),
      );

      expect(find.text('5 likes'), findsOneWidget);
      expect(find.text('2 comments'), findsOneWidget);
    });
  });
}
