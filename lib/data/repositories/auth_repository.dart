import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../../core/enums/user_role.dart';

class AuthRepository {
  static final AuthRepository _instance = AuthRepository._internal();
  factory AuthRepository() => _instance;
  AuthRepository._internal();

  final SupabaseClient _supabase = Supabase.instance.client;

  User? get currentUser => _supabase.auth.currentUser;

  // ---------------- LOGIN ----------------

  Future<UserModel> login(String email, String password) async {
    final response = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Login failed. Please check your credentials.');
    }

    final user = response.user!;

    // Fetch profile
    final profile = await _supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    final nameFromProfile = profile?['name'] as String?;
    final avatarFromProfile = profile?['avatar_url'] as String?;
    final nameFromMeta = user.userMetadata?['name'] as String?;

    return UserModel(
      id: user.id,
      name: nameFromProfile ?? nameFromMeta ?? 'User',
      email: user.email ?? email,
      avatarUrl: avatarFromProfile,
      bio: null,
      role: UserRole.user,
      postsCount: 0,
      salutesGiven: 0,
      salutesReceived: 0,
      badgeIds: const [],
      createdAt: DateTime.tryParse(user.createdAt) ?? DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }

  // ---------------- REGISTER ----------------

  Future<UserModel> register(
      String name, String email, String password) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );

    if (response.user == null) {
      throw Exception('Registration failed. Please try again.');
    }

    final user = response.user!;

    // Create profile row
    await _supabase.from('profiles').insert({
      'id': user.id,
      'name': name,
      'avatar_url': null,
    });

    return UserModel(
      id: user.id,
      name: name,
      email: email,
      avatarUrl: null,
      bio: null,
      role: UserRole.user,
      postsCount: 0,
      salutesGiven: 0,
      salutesReceived: 0,
      badgeIds: const [],
      createdAt: DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }

  // ---------------- FORGOT PASSWORD ----------------

  Future<void> forgotPassword(String email) async {
    // This will send a reset email according to Supabase Auth settings
    await _supabase.auth.resetPasswordForEmail(email);
  }

  // ---------------- LOGOUT ----------------

  Future<void> logout() async {
    await _supabase.auth.signOut();
  }

  // ---------------- UPDATE PROFILE ----------------

  Future<UserModel> updateProfile({
    String? name,
    String? bio,
    String? avatarUrl,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      throw Exception('No user logged in');
    }

    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;
    // If you add 'bio' column to profiles, you can also set updates['bio'] = bio;

    if (updates.isNotEmpty) {
      await _supabase.from('profiles').update(updates).eq('id', user.id);
    }

    // Recreate updated UserModel
    final profile = await _supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    return UserModel(
      id: user.id,
      name: (profile?['name'] as String?) ?? name ?? 'User',
      email: user.email ?? '',
      avatarUrl: (profile?['avatar_url'] as String?) ?? avatarUrl,
      bio: bio,
      role: UserRole.user,
      postsCount: 0,
      salutesGiven: 0,
      salutesReceived: 0,
      badgeIds: const [],
      createdAt: DateTime.tryParse(user.createdAt) ?? DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }
}