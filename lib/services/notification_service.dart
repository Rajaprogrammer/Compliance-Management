// lib/services/notification_service.dart
// Push Notification Service (Firebase Cloud Messaging)

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'storage_service.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static String? _fcmToken;

  // ============================================
  // Initialization
  // ============================================

  /// Initialize notification service
  static Future<void> init() async {
    // Request permission
    await requestPermission();

    // Get FCM token
    _fcmToken = await _messaging.getToken();
    if (kDebugMode) {
      print('FCM Token: $_fcmToken');
    }

    // Listen for token refresh
    _messaging.onTokenRefresh.listen((token) {
      _fcmToken = token;
      if (kDebugMode) {
        print('FC