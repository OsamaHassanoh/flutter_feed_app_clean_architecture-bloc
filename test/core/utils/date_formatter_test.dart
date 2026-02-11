import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_feed_app/core/utils/date_formatter.dart';

void main() {
  group('DateFormatter.timeAgo', () {
    test('returns "Just now" for less than a minute ago', () {
      final now = DateTime.now();
      expect(DateFormatter.timeAgo(now), 'Just now');
    });

    test('returns minutes ago', () {
      final date = DateTime.now().subtract(const Duration(minutes: 5));
      expect(DateFormatter.timeAgo(date), '5m ago');
    });

    test('returns hours ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 3));
      expect(DateFormatter.timeAgo(date), '3h ago');
    });

    test('returns days ago', () {
      final date = DateTime.now().subtract(const Duration(days: 7));
      expect(DateFormatter.timeAgo(date), '7d ago');
    });

    test('returns months ago', () {
      final date = DateTime.now().subtract(const Duration(days: 60));
      expect(DateFormatter.timeAgo(date), '2mo ago');
    });

    test('returns years ago', () {
      final date = DateTime.now().subtract(const Duration(days: 400));
      expect(DateFormatter.timeAgo(date), '1y ago');
    });
  });

  group('DateFormatter.formatDate', () {
    test('formats date correctly', () {
      final date = DateTime(2024, 2, 11);
      expect(DateFormatter.formatDate(date), 'Feb 11, 2024');
    });

    test('formats January correctly', () {
      final date = DateTime(2024, 1, 1);
      expect(DateFormatter.formatDate(date), 'Jan 1, 2024');
    });

    test('formats December correctly', () {
      final date = DateTime(2023, 12, 25);
      expect(DateFormatter.formatDate(date), 'Dec 25, 2023');
    });
  });
}
