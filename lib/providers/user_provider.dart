import 'package:flutter/foundation.dart';
import '../data/models/user_model.dart';
import '../data/repositories/user_repository.dart';
import '../data/dummy_data/dummy_users.dart';

class UserProvider extends ChangeNotifier {
  final UserRepository _userRepository = UserRepository();

  List<UserModel> _users = [];
  List<UserModel> get users => _users;

  Map<String, int> _userStats = {};
  Map<String, int> get userStats => _userStats;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // Initialize with dummy users
  UserProvider() {
    _loadDummyUsers();
  }

  // Load dummy users
  void _loadDummyUsers() {
    final dummyUsers = DummyUsers.getUsers();
    for (var user in dummyUsers) {
      _userRepository.addDummyUser(user);
    }
    _users = dummyUsers;
    notifyListeners();
  }

  // Get user by ID
  Future<UserModel?> getUserById(String id) async {
    try {
      return await _userRepository.getUserById(id);
    } catch (e) {
      debugPrint('Error getting user: $e');
      return null;
    }
  }

  // Get user stats
  Future<void> loadUserStats(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _userStats = await _userRepository.getUserStats(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load user stats: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get top contributors (leaderboard)
  Future<List<UserModel>> getTopContributors({int limit = 10}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final topUsers = await _userRepository.getTopContributors(limit: limit);
      _isLoading = false;
      notifyListeners();
      return topUsers;
    } catch (e) {
      _error = 'Failed to load leaderboard: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return [];
    }
  }

  // Update user
  Future<bool> updateUser(UserModel user) async {
    try {
      await _userRepository.updateUser(user);
      final index = _users.indexWhere((u) => u.id == user.id);
      if (index != -1) {
        _users[index] = user;
        notifyListeners();
      }
      return true;
    } catch (e) {
      debugPrint('Error updating user: $e');
      return false;
    }
  }

  // Get user rank
  int getUserRank(String userId) {
    final sortedUsers = List<UserModel>.from(_users);
    sortedUsers.sort((a, b) => b.salutesReceived.compareTo(a.salutesReceived));
    return sortedUsers.indexWhere((u) => u.id == userId) + 1;
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}