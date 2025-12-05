class AppAssets {
  // Base path
  static const String _basePath = 'assets';
  static const String _imagesPath = '$_basePath/images';
  static const String _iconsPath = '$_basePath/icons';
  static const String _animationsPath = '$_basePath/animations';
  
  // Logo
  static const String logo = '$_imagesPath/logo.png';
  static const String logoLight = '$_imagesPath/logo_light.png';
  static const String logoDark = '$_imagesPath/logo_dark.png';
  
  // Onboarding
  static const String onboarding1 = '$_imagesPath/onboarding_1.png';
  static const String onboarding2 = '$_imagesPath/onboarding_2.png';
  static const String onboarding3 = '$_imagesPath/onboarding_3.png';
  
  // Illustrations
  static const String emptyState = '$_imagesPath/empty_state.png';
  static const String errorState = '$_imagesPath/error_state.png';
  static const String noConnection = '$_imagesPath/no_connection.png';
  static const String success = '$_imagesPath/success.png';
  
  // Badges
  static const String badgeBronze = '$_iconsPath/badge_bronze.png';
  static const String badgeSilver = '$_iconsPath/badge_silver.png';
  static const String badgeGold = '$_iconsPath/badge_gold.png';
  static const String badgePlatinum = '$_iconsPath/badge_platinum.png';
  
  // Profession Icons
  static const String iconSanitation = '$_iconsPath/sanitation.png';
  static const String iconConstruction = '$_iconsPath/construction.png';
  static const String iconVendor = '$_iconsPath/vendor.png';
  static const String iconDomestic = '$_iconsPath/domestic.png';
  static const String iconDelivery = '$_iconsPath/delivery.png';
  static const String iconSecurity = '$_iconsPath/security.png';
  
  // Animations (Lottie)
  static const String animLoading = '$_animationsPath/loading.json';
  static const String animSuccess = '$_animationsPath/success.json';
  static const String animError = '$_animationsPath/error.json';
  static const String animSalute = '$_animationsPath/salute.json';
  
  // Placeholder Images
  static const String placeholderUser = '$_imagesPath/placeholder_user.png';
  static const String placeholderImage = '$_imagesPath/placeholder_image.png';
  
  // Picsum Photos (for demo)
  static String getPicsumPhoto(int id, {int width = 400, int height = 300}) {
    return 'https://picsum.photos/id/$id/$width/$height';
  }
  
  static String getRandomPicsumPhoto({int width = 400, int height = 300}) {
    return 'https://picsum.photos/$width/$height';
  }
}