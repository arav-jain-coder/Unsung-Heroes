import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<SharedPreferences> get _preferences async {
    if (_prefs != null) return _prefs!;
    await init();
    return _prefs!;
  }

  // --- Generic Methods ---
  Future<bool> saveString(String key, String value) async {
    final prefs = await _preferences;
    return await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await _preferences;
    return prefs.getString(key);
  }

  Future<bool> saveBool(String key, bool value) async {
    final prefs = await _preferences;
    return await prefs.setBool(key, value);
  }

  Future<bool> getBool(String key) async {
    final prefs = await _preferences;
    return prefs.getBool(key) ?? false;
  }

  Future<bool> remove(String key) async {
    final prefs = await _preferences;
    return await prefs.remove(key);
  }

  // --- User Specific Methods ---

  Future<bool> saveAuthToken(String token) async {
    return await saveString(AppConstants.keyAuthToken, token);
  }

  Future<String?> getAuthToken() async {
    return await getString(AppConstants.keyAuthToken);
  }

  Future<bool> removeAuthToken() async {
    return await remove(AppConstants.keyAuthToken);
  }

  Future<void> saveUserDetails({
    required String id,
    required String name,
    required String email,
  }) async {
    await saveString(AppConstants.keyUserId, id);
    await saveString(AppConstants.keyUserName, name);
    await saveString(AppConstants.keyUserEmail, email);
  }

  Future<Map<String, String?>> getUserDetails() async {
    final id = await getString(AppConstants.keyUserId);
    final name = await getString(AppConstants.keyUserName);
    final email = await getString(AppConstants.keyUserEmail);
    return {'id': id, 'name': name, 'email': email};
  }

  // CHANGED: Only clear sensitive data, not user details
  Future<void> clearSession() async {
    await removeAuthToken();
    // We DO NOT remove keyUserName or keyUserEmail here anymore.
    // This allows the app to "remember" who you were.
  }

  // If you truly want to wipe everything (e.g. "Forget me" button)
  Future<void> wipeAll() async {
    final prefs = await _preferences;
    await prefs.clear();
  }
  
  Future<String?> getThemeMode() async => await getString(AppConstants.keyThemeMode);
  Future<bool> saveThemeMode(String mode) async => await saveString(AppConstants.keyThemeMode, mode);

  Future<bool> setOnboardingComplete() async {
    return await saveBool(AppConstants.keyOnboardingComplete, true);
  }

  Future<bool> isOnboardingComplete() async {
    return await getBool(AppConstants.keyOnboardingComplete);
  }
}