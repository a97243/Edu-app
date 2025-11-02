import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress.dart';

class StorageService {
  static const String _progressKey = 'user_progress';
  static const String _languageKey = 'selected_language';
  static const String _parentalPinKey = 'parental_pin';

  static Future<void> saveProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final progressJson = jsonEncode(progress.toJson());
    await prefs.setString(_progressKey, progressJson);
  }

  static Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString(_progressKey);

    if (progressJson == null) {
      return UserProgress();
    }

    try {
      final progressMap = jsonDecode(progressJson);
      return UserProgress.fromJson(progressMap);
    } catch (e) {
      print('Error loading progress: $e');
      return UserProgress();
    }
  }

  static Future<void> saveLanguagePreference(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  static Future<String?> loadLanguagePreference() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey);
  }

  static Future<void> saveParentalPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_parentalPinKey, pin);
  }

  static Future<String?> loadParentalPin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_parentalPinKey);
  }

  static Future<bool> verifyParentalPin(String pin) async {
    final savedPin = await loadParentalPin();
    return savedPin != null && savedPin == pin;
  }

  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
