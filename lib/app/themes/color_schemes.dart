import 'package:flutter/material.dart';

class AppColorSchemes {
  // Brand Colors
  static const Color teal = Color(0xFF008080);
  static const Color terraCotta = Color(0xFFE07A5F);
  static const Color warmGrey = Color(0xFF9C8B7A);
  static const Color lightTeal = Color(0xFF4DB8B8);
  static const Color darkTeal = Color(0xFF005555);

  // Light Color Scheme
  static ColorScheme lightColorScheme = const ColorScheme.light(
    primary: teal,
    onPrimary: Colors.white,
    primaryContainer: lightTeal,
    onPrimaryContainer: darkTeal,
    
    secondary: terraCotta,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFFFDAD1),
    onSecondaryContainer: Color(0xFF8B4513),
    
    tertiary: warmGrey,
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFD7CCC8),
    onTertiaryContainer: Color(0xFF5D4037),
    
    error: Color(0xFFB3261E),
    onError: Colors.white,
    errorContainer: Color(0xFFF9DEDC),
    onErrorContainer: Color(0xFF410E0B),
    
    surface: Color(0xFFFFFBFE),
    onSurface: Color(0xFF1C1B1F),
    surfaceContainerHighest: Color(0xFFE7E0EC),
    onSurfaceVariant: Color(0xFF49454F),
    
    outline: Color(0xFF79747E),
    shadow: Colors.black,
    inverseSurface: Color(0xFF313033),
    onInverseSurface: Color(0xFFF4EFF4),
    inversePrimary: Color(0xFF80CBC4),
  );

  // Dark Color Scheme
  static ColorScheme darkColorScheme = const ColorScheme.dark(
    primary: Color(0xFF80CBC4),
    onPrimary: Color(0xFF003733),
    primaryContainer: Color(0xFF00504A),
    onPrimaryContainer: Color(0xFF9EE5DF),
    
    secondary: Color(0xFFFFB4A0),
    onSecondary: Color(0xFF5F1600),
    secondaryContainer: Color(0xFF872100),
    onSecondaryContainer: Color(0xFFFFDAD1),
    
    tertiary: Color(0xFFCCB5A8),
    onTertiary: Color(0xFF3B2F25),
    tertiaryContainer: Color(0xFF52453A),
    onTertiaryContainer: Color(0xFFE8D1C3),
    
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    errorContainer: Color(0xFF8C1D18),
    onErrorContainer: Color(0xFFF9DEDC),
    
    surface: Color(0xFF1C1B1F),
    onSurface: Color(0xFFE6E1E5),
    surfaceContainerHighest: Color(0xFF49454F),
    onSurfaceVariant: Color(0xFFCAC4D0),
    
    outline: Color(0xFF938F99),
    shadow: Colors.black,
    inverseSurface: Color(0xFFE6E1E5),
    onInverseSurface: Color(0xFF313033),
    inversePrimary: Color(0xFF006A63),
  );
}