// lib/services/storage_service.dart
// Local Storage Service (SharedPreferences)

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static SharedPreferences? _prefs;

  // ============================================
  // Initialization
  // ============================================

  /// Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Get SharedPreferences instance
  static SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // ============================================
  // Keys
  // ============================================

  static const String _keyThemeMode = 'theme_mode';
  static const String _keyLastSyncTime = 'last_sync_time';
  static const String _keyUserRole = 'user_role';
  static const String _keySidebarDays = 'sidebar_days';
  static const String _keyFilterPresets = 'filter_presets';
  static const String _keyRecentSearches = 'recent_searches';
  static const String _keyOnboardingComplete = 'onboarding_complete';
  static const String _keyNotificationsEnabled = 'notifications_enabled';

  // ============================================
  // Theme
  // ============================================

  /// Get theme mode (light, dark, system)
  static String getThemeMode() {
    return prefs.getString(_keyThemeMode) ?? 'system';
  }

  /// Set theme mode
  static Future<bool> setThemeMode(String mode) {
    return prefs.setString(_keyThemeMode, mode);
  }

  /// Check if dark mode
  static bool isDarkMode() {
    return getThemeMode() == 'dark';
  }

  // ============================================
  // User Preferences
  // ============================================

  /// Get sidebar days filter
  static int getSidebarDays() {
    return prefs.getInt(_keySidebarDays) ?? 7;
  }

  /// Set sidebar days filter
  static Future<bool> setSidebarDays(int days) {
    return prefs.setInt(_keySidebarDays, days);
  }

  /// Get cached user role
  static String? getUserRole() {
    return prefs.getString(_keyUserRole);
  }

  /// Set cached user role
  static Future<bool> setUserRole(String role) {
    return prefs.setString(_keyUserRole, role);
  }

  // ============================================
  // Filter Presets
  // ============================================

  /// Get saved filter presets
  static List<Map<String, dynamic>> getFilterPresets() {
    final json = prefs.getString(_keyFilterPresets);
    if (json == null) return [];
    try {
      final list = jsonDecode(json) as List;
      return list.cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  /// Save filter presets
  static Future<bool> saveFilterPresets(List<Map<String, dynamic>> presets) {
    return prefs.setString(_keyFilterPresets, jsonEncode(presets));
  }

  /// Add filter preset
  static Future<bool> addFilterPreset(Map<String, dynamic> preset) {
    final presets = getFilterPresets();
    presets.add(preset);
    return saveFilterPresets(presets);
  }

  /// Remove filter preset
  static Future<bool> removeFilterPreset(String name) {
    final presets = getFilterPresets();
    presets.removeWhere((p) => p['name'] == name);
    return saveFilterPresets(presets);
  }

  // ============================================
  // Recent Searches
  // ============================================

  /// Get recent searches
  static List<String> getRecentSearches() {
    return prefs.getStringList(_keyRecentSearches) ?? [];
  }

  /// Add recent search
  static Future<bool> addRecentSearch(String search) {
    final searches = getRecentSearches();
    searches.remove(search); // Remove if exists
    searches.insert(0, search); // Add to front
    if (searches.length > 10) {
      searches.removeLast(); // Keep only 10
    }
    return prefs.setStringList(_keyRecentSearches, searches);
  }

  /// Clear recent searches
  static Future<bool> clearRecentSearches() {
    return prefs.remove(_keyRecentSearches);
  }

  // ============================================
  // Sync
  // ============================================

  /// Get last sync time
  static DateTime? getLastSyncTime() {
    final ms = prefs.getInt(_keyLastSyncTime);
    if (ms == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms);
  }

  /// Set last sync time
  static Future<bool> setLastSyncTime(DateTime time) {
    return prefs.setInt(_keyLastSyncTime, time.millisecondsSinceEpoch);
  }

  // ============================================
  // Onboarding
  // ============================================

  /// Check if onboarding is complete
  static bool isOnboardingComplete() {
    return prefs.getBool(_keyOnboardingComplete) ?? false;
  }

  /// Set onboarding complete
  static Future<bool> setOnboardingComplete(bool complete) {
    return prefs.setBool(_keyOnboardingComplete, complete);
  }

  // ============================================
  // Notifications
  // ============================================

  /// Check if notifications are enabled
  static bool areNotificationsEnabled() {
    return prefs.getBool(_keyNotificationsEnabled) ?? true;
  }

  /// Set notifications enabled
  static Future<bool> setNotificationsEnabled(bool enabled) {
    return prefs.setBool(_keyNotificationsEnabled, enabled);
  }

  // ============================================
  // Generic Methods
  // ============================================

  /// Get string value
  static String? getString(String key) {
    return prefs.getString(key);
  }

  /// Set string value
  static Future<bool> setString(String key, String value) {
    return prefs.setString(key, value);
  }

  /// Get int value
  static int? getInt(String key) {
    return prefs.getInt(key);
  }

  /// Set int value
  static Future<bool> setInt(String key, int value) {
    return prefs.setInt(key, value);
  }

  /// Get bool value
  static bool? getBool(String key) {
    return prefs.getBool(key);
  }

  /// Set bool value
  static Future<bool> setBool(String key, bool value) {
    return prefs.setBool(key, value);
  }

  /// Remove key
  static Future<bool> remove(String key) {
    return prefs.remove(key);
  }

  /// Clear all data
  static Future<bool> clearAll() {
    return prefs.clear();
  }
}