import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_movies/data/models/user_profile_model.dart';

class AuthLocalDatasource {
  final SharedPreferences sharedPreferences;
  AuthLocalDatasource(this.sharedPreferences);

  static const _keySessionId = 'tmdb_session_id';
  static const _keyUserProfile = 'tmdb_user_profile';

  Future<void> saveSessionId(String sessionId) async {
    await sharedPreferences.setString(_keySessionId, sessionId);
  }

  String? getSessionId() {
    return sharedPreferences.getString(_keySessionId);
  }

  Future<void> saveUserProfile(UserProfileModel profile) async {
    final jsonStr = jsonEncode(profile.toJson());
    await sharedPreferences.setString(_keyUserProfile, jsonStr);
  }

  UserProfileModel? getCachedUserProfile() {
    final jsonStr = sharedPreferences.getString(_keyUserProfile);
    if (jsonStr == null) return null;
    try {
      final jsonMap = jsonDecode(jsonStr) as Map<String, dynamic>;
      return UserProfileModel.fromJson(jsonMap);
    } catch (e) {
      return null;
    }
  }

  Future<void> clearAuthData() async {
    await sharedPreferences.remove(_keySessionId);
    await sharedPreferences.remove(_keyUserProfile);
  }
}
