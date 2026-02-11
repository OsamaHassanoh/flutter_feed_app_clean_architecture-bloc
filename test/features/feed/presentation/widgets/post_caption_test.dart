import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/features/feed/presentation/common/widgets/post_caption.dart';

void main() {
  group('PostCaption', () {
    testWidgets('displays username and caption text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostCaption(
              username: 'testuser',
              caption: 'Hello world',
            ),
          ),
        ),
      );

      expect(find.byType(RichText), findsOneWidget);

      final richText = tester.widget<RichText>(find.byType(RichText));
      final textSpan = richText.text as TextSpan;
      final children = textSpan.children!;

      expect((children[0] as TextSpan).text, 'testuser ');
      expect((children[0] as TextSpan).style?.fontWeight, FontWeight.w600);
      expect((children[1] as TextSpan).text, 'Hello world');
    });

    testWidgets('respects maxLines parameter', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostCaption(
              username: 'user',
              caption: 'Short',
              maxLines: 2,
            ),
          ),
        ),
      );

      final richText = tester.widget<RichText>(find.byType(RichText));
      expect(richText.maxLines, 2);
      expect(richText.overflow, TextOverflow.ellipsis);
    });

    testWidgets('uses clip overflow when maxLines is null', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PostCaption(
              username: 'user',
              caption: 'No limit',
            ),
          ),
        ),
      );

      final richText = tester.widget<RichText>(find.byType(RichText));
      expect(richText.maxLines, isNull);
      expect(richText.overflow, TextOverflow.clip);
    });
  });
}
