import 'package:flutter/material.dart';

// String Extensions
extension StringExtension on String {
  // Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
  
  // Capitalize each word
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }
  
  // Check if email is valid
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }
  
  // Check if string is numeric
  bool get isNumeric {
    return double.tryParse(this) != null;
  }
  
  // Remove whitespace
  String get removeWhitespace {
    return replaceAll(RegExp(r'\s+'), '');
  }
  
  // Truncate with ellipsis
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength) + suffix;
  }
}

// DateTime Extensions
extension DateTimeExtension on DateTime {
  // Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  // Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
           month == yesterday.month &&
           day == yesterday.day;
  }
  
  // Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year &&
           month == tomorrow.month &&
           day == tomorrow.day;
  }
  
  // Get time ago string
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);
    
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}w ago';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}mo ago';
    } else {
      return '${(difference.inDays / 365).floor()}y ago';
    }
  }
}

// BuildContext Extensions
extension ContextExtension on BuildContext {
  // Get theme
  ThemeData get theme => Theme.of(this);
  
  // Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;
  
  // Get color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  
  // Get screen size
  Size get screenSize => MediaQuery.of(this).size;
  
  // Get screen width
  double get screenWidth => MediaQuery.of(this).size.width;
  
  // Get screen height
  double get screenHeight => MediaQuery.of(this).size.height;
  
  // Check if dark mode
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  
  // Check if mobile
  bool get isMobile => screenWidth < 600;
  
  // Check if tablet
  bool get isTablet => screenWidth >= 600 && screenWidth < 900;
  
  // Check if desktop
  bool get isDesktop => screenWidth >= 900;
  
  // Hide keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
  
  // Show snackbar
  void showSnackBar(String message, {Color? backgroundColor}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
  
  // Navigate to route
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }
  
  // Pop route
  void pop<T>([T? result]) {
    Navigator.of(this).pop(result);
  }
}

// List Extensions
extension ListExtension<T> on List<T> {
  // Get first element or null
  T? get firstOrNull {
    return isEmpty ? null : first;
  }
  
  // Get last element or null
  T? get lastOrNull {
    return isEmpty ? null : last;
  }
}

// Int Extensions
extension IntExtension on int {
  // Format with K, M, B suffix
  String get formatted {
    if (this >= 1000000000) {
      return '${(this / 1000000000).toStringAsFixed(1)}B';
    } else if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}M';
    } else if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(1)}K';
    }
    return toString();
  }
}