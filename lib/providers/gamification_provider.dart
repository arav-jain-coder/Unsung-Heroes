import 'package:flutter/foundation.dart';
import '../data/models/badge_model.dart';
import '../data/dummy_data/dummy_badges.dart';
import '../services/notification_service.dart';
import '../services/analytics_service.dart';

class GamificationProvider extends ChangeNotifier {
  final NotificationService _notificationService = NotificationService();
  final AnalyticsService _analyticsService = AnalyticsService();

  List<BadgeModel> _badges = [];
  List<BadgeModel> get badges => _badges;

  List<BadgeModel> get earnedBadges =>
      _badges.where((b) => b.isEarned).toList();
  List<BadgeModel> get unearnedBadges =>
      _badges.where((b) => !b.isEarned).toList();

  int _totalPoints = 0;
  int get totalPoints => _totalPoints;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  GamificationProvider() {
    _loadBadges();
  }

  void _loadBadges() {
    // In a real app, we would load user's earned badges from Supabase here.
    // For now, we load dummy badges (all locked by default).
    _badges = DummyBadges.getBadges();
    notifyListeners();
  }

  /// Checks and unlocks badges based on user activity
  Future<void> checkBadgeUnlock({
    required int postsCount,
    required int salutesGiven,
    required int salutesReceived,
  }) async {
    final unlockedBadges = <BadgeModel>[];

    for (int i = 0; i < _badges.length; i++) {
      final badge = _badges[i];
      if (badge.isEarned) continue;

      bool shouldUnlock = false;

      switch (badge.id) {
        case 'badge_first_post':
          shouldUnlock = postsCount >= 1;
          break;
        case 'badge_three_posts':
          shouldUnlock = postsCount >= 3;
          break;
        case 'badge_ten_posts':
          shouldUnlock = postsCount >= 10;
          break;
        case 'badge_first_salute_given':
          shouldUnlock = salutesGiven >= 1;
          break;
        case 'badge_ten_salutes_given':
          shouldUnlock = salutesGiven >= 10;
          break;
        case 'badge_fifty_salutes_given':
          shouldUnlock = salutesGiven >= 50;
          break;
        case 'badge_first_salute_received':
          shouldUnlock = salutesReceived >= 1;
          break;
        case 'badge_ten_salutes_received':
          shouldUnlock = salutesReceived >= 10;
          break;
        case 'badge_fifty_salutes_received':
          shouldUnlock = salutesReceived >= 50;
          break;
        case 'badge_one_hundred_salutes_received':
          shouldUnlock = salutesReceived >= 100;
          break;
        case 'badge_two_hundred_salutes_received':
          shouldUnlock = salutesReceived >= 200;
          break;
      }

      if (shouldUnlock) {
        final updatedBadge = badge.copyWith(
          isEarned: true,
          earnedAt: DateTime.now(),
        );
        
        _badges[i] = updatedBadge;
        unlockedBadges.add(updatedBadge);
        
        // Add points for the badge
        _totalPoints += updatedBadge.requiredPoints * 10; 
      }
    }

    if (unlockedBadges.isNotEmpty) {
      notifyListeners();
      
      // Show notifications
      for (var badge in unlockedBadges) {
        debugPrint('🏆 Badge Unlocked: ${badge.name}');
        await _notificationService.showBadgeNotification(
          badgeName: badge.name,
        );
        
        await _analyticsService.logBadgeEarned(
          badgeId: badge.id,
          badgeName: badge.name,
        );
      }
    }
  }

  BadgeModel? getBadgeById(String id) {
    try {
      return _badges.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  int getLevel() {
    if (_totalPoints < 100) return 1;
    if (_totalPoints < 250) return 2;
    if (_totalPoints < 500) return 3;
    if (_totalPoints < 1000) return 4;
    return 5;
  }

  double getProgressToNextLevel() {
    final level = getLevel();
    final currentLevelPoints = _getLevelThreshold(level);
    final nextLevelPoints = _getLevelThreshold(level + 1);
    
    final progress = (_totalPoints - currentLevelPoints) / 
                    (nextLevelPoints - currentLevelPoints);
    
    return progress.clamp(0.0, 1.0);
  }

  int _getLevelThreshold(int level) {
    switch (level) {
      case 1: return 0;
      case 2: return 100;
      case 3: return 250;
      case 4: return 500;
      case 5: return 1000;
      default: return 1000;
    }
  }

  void addPoints(int points) {
    _totalPoints += points;
    notifyListeners();
  }

  String getUserRank() {
    final earnedCount = earnedBadges.length;
    
    if (earnedCount >= 10) return 'Legend';
    if (earnedCount >= 5) return 'Hero';
    if (earnedCount >= 2) return 'Supporter';
    return 'Newcomer';
  }

  Future<void> refresh() async {
    _loadBadges();
  }
}