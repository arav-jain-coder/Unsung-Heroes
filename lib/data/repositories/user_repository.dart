import '../models/user_model.dart';

class UserRepository {
  // Singleton pattern
  static final UserRepository _instance = UserRepository._internal();
  factory UserRepository() => _instance;
  UserRepository._internal();

  final Map<String, UserModel> _users = {};

  // Get user by ID
  Future<UserModel?> getUserById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _users[id];
  }

  // Get user stats
  Future<Map<String, int>> getUserStats(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final user = _users[userId];
    
    if (user != null) {
      return {
        'postsCount': user.postsCount,
        'salutesGiven': user.salutesGiven,
        'salutesReceived': user.salutesReceived,
        'badgesCount': user.badgeIds.length,
      };
    }
    
    return {
      'postsCount': 0,
      'salutesGiven': 0,
      'salutesReceived': 0,
      'badgesCount': 0,
    };
  }

  // Update user
  Future<UserModel> updateUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _users[user.id] = user;
    return user;
  }

  // Get top contributors (leaderboard)
  Future<List<UserModel>> getTopContributors({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final users = _users.values.toList();
    users.sort((a, b) => b.salutesReceived.compareTo(a.salutesReceived));
    return users.take(limit).toList();
  }

  // Add dummy user (for testing)
  void addDummyUser(UserModel user) {
    _users[user.id] = user;
  }
}