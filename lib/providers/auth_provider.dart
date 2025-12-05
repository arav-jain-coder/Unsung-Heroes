import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'; // Needed for BuildContext
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart'; // Needed for read
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';
import '../services/analytics_service.dart';
import 'gamification_provider.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();
  final AnalyticsService _analyticsService = AnalyticsService();
  final SupabaseClient _supabase = Supabase.instance.client;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // We need a reference to check badges.
  // Best practice is usually passing this in, but for simplicity we will accept context in helper methods.

  // ---------------- INIT ----------------

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = _supabase.auth.currentUser;

      if (user != null) {
        final profile = await _supabase
            .from('profiles')
            .select()
            .eq('id', user.id)
            .maybeSingle();

        _currentUser = UserModel(
          id: user.id,
          name: (profile?['name'] as String?) ??
              (user.userMetadata?['name'] as String?) ??
              'User',
          email: user.email ?? '',
          avatarUrl: profile?['avatar_url'] as String?,
          bio: null,
          postsCount: 0, // In a real app, fetch this from DB count
          salutesGiven: 0, // In a real app, fetch this from DB count
          salutesReceived: 0,
          badgeIds: const [],
          createdAt: DateTime.tryParse(user.createdAt) ?? DateTime.now(),
          lastLoginAt: DateTime.now(),
        );

        _isAuthenticated = true;
        await _analyticsService.setUserId(user.id);
      } else {
        _isAuthenticated = false;
      }
    } catch (e) {
      debugPrint('Error initializing auth: $e');
      _isAuthenticated = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  // ---------------- LOGIN ----------------

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authRepository.login(email, password);
      _currentUser = user;
      _isAuthenticated = true;
      await _analyticsService.setUserId(user.id);
      await _analyticsService.logLogin('email');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Login error: $e');
      _errorMessage = e.toString();
      _isLoading = false;
      _isAuthenticated = false;
      notifyListeners();
      return false;
    }
  }

  // ---------------- REGISTER ----------------

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authRepository.register(name, email, password);
      _currentUser = user;
      _isAuthenticated = true;
      await _analyticsService.setUserId(user.id);
      await _analyticsService.logSignUp('email');
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Register error: $e');
      _errorMessage = e.toString();
      _isLoading = false;
      _isAuthenticated = false;
      notifyListeners();
      return false;
    }
  }

  // ---------------- LOGOUT ----------------

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authRepository.logout();
      _currentUser = null;
      _isAuthenticated = false;
      _errorMessage = null;
    } catch (e) {
      debugPrint('Logout error: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  // ---------------- PROFILE UPDATE ----------------

  Future<bool> updateProfile({
    String? name,
    String? bio,
    XFile? imageFile,
  }) async {
    if (_currentUser == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      String? avatarUrl = _currentUser!.avatarUrl;

      if (imageFile != null) {
        final fileExt = imageFile.path.split('.').last;
        final fileName =
            '${_currentUser!.id}_${DateTime.now().millisecondsSinceEpoch}.$fileExt';
        final filePath = 'avatars/$fileName';
        final bytes = await imageFile.readAsBytes();

        await _supabase.storage.from('hero-images').uploadBinary(
              filePath,
              bytes,
              fileOptions: const FileOptions(upsert: true),
            );

        avatarUrl =
            _supabase.storage.from('hero-images').getPublicUrl(filePath);
      }

      final updatedUser = await _authRepository.updateProfile(
        name: name,
        bio: bio,
        avatarUrl: avatarUrl,
      );

      _currentUser = _currentUser!.copyWith(
        name: updatedUser.name,
        bio: updatedUser.bio,
        avatarUrl: updatedUser.avatarUrl,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Update profile error: $e');
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ---------------- FORGOT PASSWORD ----------------

  Future<bool> forgotPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await _authRepository.forgotPassword(email);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Forgot password error: $e');
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // ---------------- STATS & BADGES ----------------

  /// Call this when a post is created successfully
  void incrementPostsCount(BuildContext context) {
    if (_currentUser == null) return;
    _currentUser =
        _currentUser!.copyWith(postsCount: _currentUser!.postsCount + 1);
    notifyListeners();

    // Check for badges
    _checkBadges(context);
  }

  /// Call this when you salute someone
  void incrementSalutesGiven(BuildContext context) {
    if (_currentUser == null) return;
    _currentUser =
        _currentUser!.copyWith(salutesGiven: _currentUser!.salutesGiven + 1);
    notifyListeners();

    // Check for badges
    _checkBadges(context);
  }

  void decrementSalutesGiven() {
    if (_currentUser == null) return;
    if (_currentUser!.salutesGiven == 0) return;
    _currentUser =
        _currentUser!.copyWith(salutesGiven: _currentUser!.salutesGiven - 1);
    notifyListeners();
  }

  void _checkBadges(BuildContext context) {
    if (_currentUser == null) return;
    context.read<GamificationProvider>().checkBadgeUnlock(
          postsCount: _currentUser!.postsCount,
          salutesGiven: _currentUser!.salutesGiven,
          salutesReceived: _currentUser!.salutesReceived,
        );
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}