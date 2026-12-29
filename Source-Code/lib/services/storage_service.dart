import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/custom_gradient.dart';
import '../models/saved_item.dart';
import '../models/user_account.dart';

class StorageService {
  static const String _savedItemsKey = 'colora_saved_items_v1';
  static const String _exploredGuidesKey = 'colora_explored_guides_v1';
  static const String _themeModeKey = 'colora_theme_mode_v1';
  static const String _customGradientsKey = 'colora_custom_gradients_v1';
  static const String _accountsKey = 'colora_user_accounts_v1';
  static const String _sessionUserIdKey = 'colora_session_user_id_v1';

  Future<List<UserAccount>> loadAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_accountsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(UserAccount.fromJson)
          .where((account) => account.id.isNotEmpty && account.email.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveAccounts(List<UserAccount> accounts) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(accounts.map((e) => e.toJson()).toList());
    await prefs.setString(_accountsKey, encoded);
  }

  Future<String?> loadSessionUserId() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_sessionUserIdKey);
    if (value == null || value.isEmpty) return null;
    return value;
  }

  Future<void> saveSessionUserId(String? userId) async {
    final prefs = await SharedPreferences.getInstance();
    if (userId == null || userId.isEmpty) {
      await prefs.remove(_sessionUserIdKey);
    } else {
      await prefs.setString(_sessionUserIdKey, userId);
    }
  }

  Future<List<SavedItem>> loadSavedItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_savedItemsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(SavedItem.fromJson)
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveItems(List<SavedItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_savedItemsKey, encoded);
  }

  Future<Set<String>> loadExploredGuides() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_exploredGuidesKey);
    return list?.toSet() ?? <String>{};
  }

  Future<void> saveExploredGuides(Set<String> guideIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_exploredGuidesKey, guideIds.toList());
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_themeModeKey);
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_themeModeKey, value);
  }

  Future<List<CustomGradient>> loadCustomGradients() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_customGradientsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(CustomGradient.fromJson)
          .where((g) => g.id.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCustomGradients(List<CustomGradient> gradients) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(gradients.map((e) => e.toJson()).toList());
    await prefs.setString(_customGradientsKey, encoded);
  }
}
