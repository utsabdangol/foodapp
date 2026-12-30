import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:foodapp/models/profile.dart';

class ProfileStorage {
  static final _prefs = SharedPreferencesAsync();
  static const _key = 'profile';

  static Future<UserProfile> load() async {
    final text = await _prefs.getString(_key);
    if (text == null) return UserProfile();
    return UserProfile.fromJson(jsonDecode(text) as Map<String, dynamic>);
  }

  static Future<void> save(UserProfile profile) =>
      _prefs.setString(_key, jsonEncode(profile.toJson()));
}
