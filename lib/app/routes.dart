import 'package:flutter/material.dart';

// Core Screens
import '../screens/splash/splash_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';

// Auth
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/forgot_password_screen.dart';

// Home & Navigation
import '../screens/home/main_navigation.dart';

// Knowledge Hub
import '../screens/knowledge_hub/knowledge_hub_screen.dart';
import '../screens/knowledge_hub/profession_detail_screen.dart';
import '../data/models/profession_info.dart';
import '../screens/knowledge_hub/quiz_screen.dart';

// Community
import '../screens/community/community_screen.dart';
import '../screens/community/add_hero_screen.dart';
import '../screens/community/post_detail_screen.dart';
import '../data/models/local_hero_post.dart';

// Profile
import '../screens/profile/profile_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/profile/my_contributions_screen.dart';

// Impact
import '../screens/impact/impact_dashboard_screen.dart';

// Badges & Leaderboard
import '../screens/badges/badges_screen.dart';
import '../screens/badges/leaderboard_screen.dart';

// Campaigns
import '../screens/campaigns/campaigns_screen.dart';
import '../screens/campaigns/campaign_detail_screen.dart';
import '../data/models/campaign_model.dart';

// Resources
import '../screens/resources/resources_screen.dart';
import '../screens/resources/ngo_directory_screen.dart';
import '../screens/resources/helplines_screen.dart';

// Notifications
import '../screens/notifications/notifications_screen.dart';

// Settings
import '../screens/settings/settings_screen.dart';
import '../screens/settings/theme_settings_screen.dart';
import '../screens/settings/language_screen.dart';
import '../screens/settings/privacy_screen.dart';
import '../screens/settings/about_screen.dart';
import '../screens/settings/help_screen.dart';

class AppRoutes {
  // Core
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  // Auth
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Home
  static const String home = '/home';

  // Knowledge Hub
  static const String knowledgeHub = '/knowledge-hub';
  static const String professionDetail = '/profession-detail';
  static const String quiz = '/quiz';

  // Community
  static const String community = '/community';
  static const String addHero = '/add-hero';
  static const String postDetail = '/post-detail';

  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String myContributions = '/my-contributions';

  // Impact
  static const String impactDashboard = '/impact-dashboard';

  // Badges & Leaderboard
  static const String badges = '/badges';
  static const String leaderboard = '/leaderboard';

  // Campaigns
  static const String campaigns = '/campaigns';
  static const String campaignDetail = '/campaign-detail';

  // Resources
  static const String resources = '/resources';
  static const String ngoDirectory = '/ngo-directory';
  static const String helplines = '/helplines';

  // Notifications
  static const String notifications = '/notifications';

  // Settings
  static const String settingsRoute = '/settings';
  static const String themeSettings = '/theme-settings';
  static const String language = '/language';
  static const String privacy = '/privacy';
  static const String about = '/about';
  static const String help = '/help';

  // ------------- ROUTE GENERATOR -------------

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      // Core
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      // Auth
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case forgotPassword:
        return MaterialPageRoute(
            builder: (_) => const ForgotPasswordScreen());

      // Home
      case home:
        return MaterialPageRoute(builder: (_) => const MainNavigation());

      // Knowledge Hub
      case knowledgeHub:
        return MaterialPageRoute(
            builder: (_) => const KnowledgeHubScreen());

      case professionDetail:
        final args = routeSettings.arguments;
        if (args is ProfessionInfo) {
          return MaterialPageRoute(
            builder: (_) => ProfessionDetailScreen(profession: args),
          );
        }
        // Fallback
        return MaterialPageRoute(
          builder: (_) => const KnowledgeHubScreen(),
        );

      case quiz:
        return MaterialPageRoute(builder: (_) => const QuizScreen());

      // Community
      case community:
        return MaterialPageRoute(builder: (_) => const CommunityScreen());
      case addHero:
        return MaterialPageRoute(builder: (_) => const AddHeroScreen());
      case postDetail:
        final args = routeSettings.arguments;
        if (args is LocalHeroPost) {
          return MaterialPageRoute(
            builder: (_) => PostDetailScreen(post: args),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const CommunityScreen(),
        );

      // Profile
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case myContributions:
        return MaterialPageRoute(
            builder: (_) => const MyContributionsScreen());

      // Impact
      case impactDashboard:
        return MaterialPageRoute(
            builder: (_) => const ImpactDashboardScreen());

      // Badges & Leaderboard
      case badges:
        return MaterialPageRoute(builder: (_) => const BadgesScreen());
      case leaderboard:
        return MaterialPageRoute(builder: (_) => const LeaderboardScreen());

      // Campaigns
      case campaigns:
        return MaterialPageRoute(builder: (_) => const CampaignsScreen());
      case campaignDetail:
        final args = routeSettings.arguments;
        if (args is CampaignModel) {
          return MaterialPageRoute(
            builder: (_) => CampaignDetailScreen(campaign: args),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const CampaignsScreen(),
        );

      // Resources
      case resources:
        return MaterialPageRoute(builder: (_) => const ResourcesScreen());
      case ngoDirectory:
        return MaterialPageRoute(
            builder: (_) => const NgoDirectoryScreen());
      case helplines:
        return MaterialPageRoute(builder: (_) => const HelplinesScreen());

      // Notifications
      case notifications:
        return MaterialPageRoute(
            builder: (_) => const NotificationsScreen());

      // Settings
      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case themeSettings:
        return MaterialPageRoute(
            builder: (_) => const ThemeSettingsScreen());
      case language:
        return MaterialPageRoute(builder: (_) => const LanguageScreen());
      case privacy:
        return MaterialPageRoute(builder: (_) => const PrivacyScreen());
      case about:
        return MaterialPageRoute(builder: (_) => const AboutScreen());
      case help:
        return MaterialPageRoute(builder: (_) => const HelpScreen());

      // Default / Unknown route
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route not found: ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}