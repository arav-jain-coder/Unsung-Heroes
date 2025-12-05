class AppConstants {
  // App Info
  static const String appName = 'UnsungHeroes';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Honoring the Backbone of Society';
  
  // API Configuration
  static const String baseUrl = 'https://api.unsungheroes.com';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyFirstLaunch = 'first_launch';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Image Configuration
  static const int maxImageSizeMB = 5;
  static const int imageQuality = 85;
  static const List<String> allowedImageFormats = ['jpg', 'jpeg', 'png'];
  
  // Gamification
  static const int salutesForBronze = 10;
  static const int salutesForSilver = 50;
  static const int salutesForGold = 100;
  static const int postsForContributor = 5;
  static const int postsForAmbassador = 20;
  
  // Social
  static const int maxStoryLength = 500;
  static const int maxCommentLength = 200;
  static const int maxNameLength = 50;
  
  // Cache Duration
  static const Duration cacheShortDuration = Duration(minutes: 5);
  static const Duration cacheMediumDuration = Duration(hours: 1);
  static const Duration cacheLongDuration = Duration(days: 1);
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Profession Categories
  static const List<String> professionCategories = [
    'All',
    'Sanitation',
    'Construction',
    'Street Vendors',
    'Domestic Workers',
    'Delivery Personnel',
    'Security Guards',
    'Agriculture',
    'Healthcare Support',
    'Others',
  ];
  
  // Support
  static const String supportEmail = 'support@unsungheroes.com';
  static const String feedbackEmail = 'feedback@unsungheroes.com';
  static const String privacyPolicyUrl = 'https://unsungheroes.com/privacy';
  static const String termsOfServiceUrl = 'https://unsungheroes.com/terms';
  
  // Social Media
  static const String facebookUrl = 'https://facebook.com/unsungheroes';
  static const String twitterUrl = 'https://twitter.com/unsungheroes';
  static const String instagramUrl = 'https://instagram.com/unsungheroes';
  static const String linkedinUrl = 'https://linkedin.com/company/unsungheroes';
}