// Core Layer - Shared Date Formatting Utility

class DateFormatter {
  const DateFormatter._();

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  /// Returns a relative time string like "2h ago", "3d ago", "Just now".
  /// Uses UTC-based [now] parameter for testability; defaults to DateTime.now().
  static String timeAgo(DateTime dateTime, {DateTime? now}) {
    final currentTime = now ?? DateTime.now();
    final difference = currentTime.difference(dateTime);

    if (difference.isNegative) {
      return 'Just now';
    }

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return '${years}y ago';
    } else if (difference.inDays > 30) {
      final months = _monthsBetween(dateTime, currentTime);
      return '${months > 0 ? months : 1}mo ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  /// Calculates the number of calendar months between two dates.
  static int _monthsBetween(DateTime from, DateTime to) {
    return (to.year - from.year) * 12 + to.month - from.month;
  }

  /// Returns a formatted date string like "Feb 11, 2024"
  static String formatDate(DateTime date) {
    return '${_months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
