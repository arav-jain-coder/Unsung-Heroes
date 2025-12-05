import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'routes.dart';
import 'themes/app_theme.dart';
import '../screens/splash/splash_screen.dart';

class UnsungHeroesApp extends StatelessWidget {
  const UnsungHeroesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'UnsungHeroes',
          debugShowCheckedModeBanner: false,
          
          // Theme Configuration
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          
          // Routes
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRoutes.generateRoute,
          
          // Home
          home: const SplashScreen(),
        );
      },
    );
  }
}