/// Utility class for date formatting
class DateFormatter {
  static const List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// Format date to "Month Day, Year" format
  static String formatDate(String? dateTimeString) {
    if (dateTimeString == null) return '';

    try {
      final dateTime = DateTime.parse(dateTimeString).toLocal();
      return '${_months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year}';
    } catch (e) {
      return '';
    }
  }

  /// Format time to "12:00 AM/PM" format
  static String formatTime(String? dateTimeString) {
    if (dateTimeString == null) return '';

    try {
      final dateTime = DateTime.parse(dateTimeString).toLocal();
      final hour = dateTime.hour;
      final minute = dateTime.minute.toString().padLeft(2, '0');
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:$minute $period';
    } catch (e) {
      return '';
    }
  }

  /// Format date and time to "Month Day, Year at 12:00 AM/PM" format
  static String formatDateTime(String? dateTimeString) {
    if (dateTimeString == null) return '';

    final date = formatDate(dateTimeString);
    final time = formatTime(dateTimeString);

    if (date.isEmpty || time.isEmpty) return '';

    return '$date at $time';
  }

  /// Get relative time (e.g., "2 hours ago", "3 days ago")
  static String getRelativeTime(String? dateTimeString) {
    if (dateTimeString == null) return '';

    try {
      final dateTime = DateTime.parse(dateTimeString).toLocal();
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inSeconds < 60) {
        return 'Just now';
      } else if (difference.inMinutes < 60) {
        final minutes = difference.inMinutes;
        return '$minutes minute${minutes != 1 ? 's' : ''} ago';
      } else if (difference.inHours < 24) {
        final hours = difference.inHours;
        return '$hours hour${hours != 1 ? 's' : ''} ago';
      } else if (difference.inDays < 7) {
        final days = difference.inDays;
        return '$days day${days != 1 ? 's' : ''} ago';
      } else if (difference.inDays < 30) {
        final weeks = (difference.inDays / 7).floor();
        return '$weeks week${weeks != 1 ? 's' : ''} ago';
      } else if (difference.inDays < 365) {
        final months = (difference.inDays / 30).floor();
        return '$months month${months != 1 ? 's' : ''} ago';
      } else {
        final years = (difference.inDays / 365).floor();
        return '$years year${years != 1 ? 's' : ''} ago';
      }
    } catch (e) {
      return '';
    }
  }
}
