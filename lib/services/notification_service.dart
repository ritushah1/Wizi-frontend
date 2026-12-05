import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../base/common_methods.dart';

/// Service to handle Firebase Cloud Messaging and local notifications
class NotificationService {
  // Singleton pattern
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Android notification channel for foreground notifications
  static const AndroidNotificationChannel _androidChannel = AndroidNotificationChannel(
    'idNotification',
    'Tankhwa Patra - HCMS',
    importance: Importance.max,
    playSound: true,
  );

  /// Callback for when a notification is tapped (from system tray)
  Function(NotificationResponse)? onNotificationTapped;

  /// Callback for when a message is received while app is in foreground
  Function(RemoteMessage)? onMessageReceived;

  /// Callback for when a notification is tapped while app is in background
  Function(RemoteMessage)? onMessageOpenedApp;

  /// Initialize the notification service
  /// Must be called during app startup
  Future<void> initialize({
    Function(NotificationResponse)? onNotificationTap,
    Function(RemoteMessage)? onMessage,
    Function(RemoteMessage)? onOpenedApp,
  }) async {
    onNotificationTapped = onNotificationTap;
    onMessageReceived = onMessage;
    onMessageOpenedApp = onOpenedApp;

    await _initializeLocalNotifications();
    await _requestPermissions();
    await _setupMessageHandlers();
  }

  /// Initialize local notifications plugin
  Future<void> _initializeLocalNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/launcher_icon');
    const ios = DarwinInitializationSettings(
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentBanner: true,
      defaultPresentSound: true,
      requestBadgePermission: true,
      requestCriticalPermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(android: android, iOS: ios);

    await _localNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (NotificationResponse details) async {
        onNotificationTapped?.call(details);
      },
    );

    // Create Android notification channel
    final platform =
        _localNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(_androidChannel);
  }

  /// Request notification permissions from the user
  Future<void> _requestPermissions() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  /// Setup Firebase message handlers
  Future<void> _setupMessageHandlers() async {
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      // Handle calendar update flag
      await _handleCalendarUpdate(message);

      // Show notification on Android when app is in foreground
      if (defaultTargetPlatform == TargetPlatform.android) {
        final notification = message.notification;
        if (notification != null) {
          await _showLocalNotification(message);
        }
      }

      // Trigger custom callback
      onMessageReceived?.call(message);
    });

    // Handle notification tap when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      await _handleCalendarUpdate(message);
      onMessageOpenedApp?.call(message);
    });
  }

  /// Check if the app was launched from a notification
  /// Returns the initial message if available
  Future<RemoteMessage?> getInitialMessage() async {
    return await FirebaseMessaging.instance.getInitialMessage();
  }

  /// Show a local notification (for Android foreground notifications)
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    await _localNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      stripHtml(notification.body ?? ''),
      NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          icon: '@mipmap/launcher_icon',
        ),
      ),
      payload: jsonEncode(message.toMap()),
    );
  }

  /// Handle calendar update flag for leave applications
  Future<void> _handleCalendarUpdate(RemoteMessage message) async {
    String screenName = message.data['screen'] ?? '';
    if (screenName == 'leave' || screenName == 'leaveauth') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('updateCalendar', true);
    }
  }

  /// Parse notification payload from local notification tap
  Map<String, dynamic>? parseNotificationPayload(String? payload) {
    if (payload == null) return null;

    try {
      debugPrint('Raw payload: $payload');
      final Map<String, dynamic> notificationData = json.decode(payload);
      return notificationData['data'] as Map<String, dynamic>?;
    } catch (e) {
      debugPrint('Error parsing notification payload: $e');
      return null;
    }
  }
}
