import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryTeal = Color(0xFF008080);
  static const Color lightTeal = Color(0xFF4DB8B8);
  static const Color darkTeal = Color(0xFF005555);
  
  // Secondary Colors
  static const Color terraCotta = Color(0xFFE07A5F);
  static const Color lightTerraCotta = Color(0xFFFFB4A0);
  static const Color darkTerraCotta = Color(0xFF8B4513);
  
  // Tertiary Colors
  static const Color warmGrey = Color(0xFF9C8B7A);
  static const Color lightWarmGrey = Color(0xFFD7CCC8);
  static const Color darkWarmGrey = Color(0xFF5D4037);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFB3261E);
  static const Color info = Color(0xFF2196F3);
  
  // Special Colors
  static const Color salutePrimary = Color(0xFFFFD700);
  static const Color saluteSecondary = Color(0xFFFFA500);
  static const Color badgeBronze = Color(0xFFCD7F32);
  static const Color badgeSilver = Color(0xFFC0C0C0);
  static const Color badgeGold = Color(0xFFFFD700);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryTeal, lightTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [terraCotta, lightTerraCotta],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient warmGradient = LinearGradient(
    colors: [warmGrey, lightWarmGrey],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Shadow Colors (Fixed Deprecation)
  static Color shadowLight = Colors.black.withValues(alpha: 0.1);
  static Color shadowMedium = Colors.black.withValues(alpha: 0.2);
  static Color shadowDark = Colors.black.withValues(alpha: 0.3);
}