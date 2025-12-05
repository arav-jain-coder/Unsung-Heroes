import 'package:intl/intl.dart';

class DateFormatter {
  // Format date as "Jan 1, 2024"
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, y').format(date);
  }
  
  // Format date as "January 1, 2024"
  static String formatDateLong(DateTime date) {
    return DateFormat('MMMM d, y').format(date);
  }
  
  // Format date as "01/01/2024"
  static String formatDateShort(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }
  
  // Format time as "2:30 PM"
  static String formatTime(DateTime date) {
    return DateFormat('h:mm a').format(date);
  }
  
  // Format date and time as "Jan 1, 2024 at 2:30 PM"
  static String formatDateTime(DateTime date) {
    return DateFormat('MMM d, y \'at\' h:mm a').format(date);
  }
  
  // Format as relative time ("2 hours ago", "3 days ago")
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }
  
  // Format day of week ("Monday", "Tuesday")
  static String formatDayOfWeek(DateTime date) {
    return DateFormat('EEEE').format(date);
  }
  
  // Format month and year ("January 2024")
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM y').format(date);
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
           date.month == now.month &&
           date.day == now.day;
  }
  
  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
           date.month == yesterday.month &&
           date.day == yesterday.day;
  }
  
  // Format smart (shows "Today", "Yesterday", or date)
  static String formatSmart(DateTime date) {
    if (isToday(date)) {
      return 'Today at ${formatTime(date)}';
    } else if (isYesterday(date)) {
      return 'Yesterday at ${formatTime(date)}';
    } else if (DateTime.now().difference(date).inDays < 7) {
      return '${formatDayOfWeek(date)} at ${formatTime(date)}';
    } else {
      return formatDateTime(date);
    }
  }
}