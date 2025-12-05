import 'package:flutter/foundation.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;
    debugPrint('Analytics initialized');
  }

  Future<void> logEvent(String eventName, {Map<String, dynamic>? parameters}) async {
    if (!_initialized) await initialize();
    debugPrint('Event logged: $eventName with parameters: $parameters');
  }

  Future<void> setUserId(String userId) async {
    if (!_initialized) await initialize();
    debugPrint('User ID set: $userId');
  }

  Future<void> setUserProperty({required String name, required String value}) async {
    if (!_initialized) await initialize();
    debugPrint('User property set: $name = $value');
  }

  // ... existing event methods remain the same ...
  // (Keep the rest of your event methods but ensure no print() is used)
  
  // Example for one method:
  Future<void> logScreenView(String screenName) async {
    await logEvent('screen_view', parameters: {'screen_name': screenName});
  }
  // Add other methods from previous code
  Future<void> logAppOpen() async => await logEvent('app_open');
  Future<void> logLogin(String method) async => await logEvent('login', parameters: {'method': method});
  Future<void> logSignUp(String method) async => await logEvent('sign_up', parameters: {'method': method});
  Future<void> logPostCreated({required String profession}) async => await logEvent('post_created', parameters: {'profession': profession});
  Future<void> logPostViewed({required String postId, required String profession}) async => await logEvent('post_viewed', parameters: {'post_id': postId, 'profession': profession});
  Future<void> logSalute({required String postId, required String profession}) async => await logEvent('salute_given', parameters: {'post_id': postId, 'profession': profession});
  Future<void> logUnsalute({required String postId}) async => await logEvent('salute_removed', parameters: {'post_id': postId});
  Future<void> logCommentAdded({required String postId}) async => await logEvent('comment_added', parameters: {'post_id': postId});
  Future<void> logProfessionViewed({required String professionId, required String professionName}) async => await logEvent('profession_viewed', parameters: {'profession_id': professionId, 'profession_name': professionName});
  Future<void> logBadgeEarned({required String badgeId, required String badgeName}) async => await logEvent('badge_earned', parameters: {'badge_id': badgeId, 'badge_name': badgeName});
  Future<void> logThemeChanged(String theme) async => await logEvent('theme_changed', parameters: {'theme': theme});
}