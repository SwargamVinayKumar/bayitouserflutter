import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

@pragma('vm:entry-point')
Future<void> onActionReceivedMethod(ReceivedAction receivedAction) async {
  print("Action received: ${receivedAction.payload}");
}

class FireBaseNotification {
  static final _firebaseMessaging = FirebaseMessaging.instance;

  /// Initialize Awesome Notifications and Firebase Messaging
  Future<void> initNotifications() async {
    await initAwesomeNotification();

    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Set background messaging handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    initPushNotification();
    setListeners();
    await requestPermissions();
  }

  /// Initialize Awesome Notifications
  Future<void> initAwesomeNotification() async {
    await AwesomeNotifications().initialize(
      null, // app icon (default)
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Basic Notifications',
          channelDescription: 'Notification channel for app alerts',
          importance: NotificationImportance.Max,
          defaultColor: const Color(0xFF9D50DD),
          ledColor: const Color(0xFF9D50DD),
        ),
      ],
      debug: true,
    );

    // --- PRINT FCM TOKEN FOR TESTING ---
    try {
      // On iOS, wait for APNs token to be available before getting FCM token
      if (Platform.isIOS) {
        String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        int retries = 0;
        while (apnsToken == null && retries < 10) {
          await Future.delayed(const Duration(milliseconds: 500));
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          retries++;
        }
      }

      String? fcmToken = await FirebaseMessaging.instance.getToken();
      print("=================================================");
      print("🔥 FCM TOKEN: $fcmToken");
      print("=================================================");
    } catch (e) {
      print("Error getting FCM token: $e");
    }
  }

  /// Request notification permissions for iOS and Android
  Future<void> requestPermissions() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  }

  /// Wait for the APNs token to become available (iOS only).
  /// Returns true when the token is ready, false otherwise.
  static Future<bool> _ensureApnsTokenReady({
    int maxRetries = 10,
    Duration delay = const Duration(milliseconds: 500),
  }) async {
    if (!Platform.isIOS) return true; // Android doesn't need APNs

    String? apnsToken = await _firebaseMessaging.getAPNSToken();
    int retries = 0;

    while (apnsToken == null && retries < maxRetries) {
      await Future.delayed(delay);
      apnsToken = await _firebaseMessaging.getAPNSToken();
      retries++;
      print("Waiting for APNs token... attempt ${retries + 1}");
    }

    if (apnsToken == null) {
      print("APNs token not available after ${maxRetries + 1} attempts");
      return false;
    }

    print("APNs token ready: $apnsToken");
    return true;
  }

  /// Subscribe user ID to FCM topic
  static Future<void> subscribeToUserTopic(String userId) async {
    try {
      if (userId.isEmpty) return;

      final sanitizedId = userId.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');

      // On iOS, wait for APNs token before subscribing
      final apnsReady = await _ensureApnsTokenReady();
      if (!apnsReady) {
        print("Skipping subscription: APNs token unavailable");
        return;
      }

      await _firebaseMessaging.subscribeToTopic(sanitizedId);
      print("Subscribed to FCM topic for user: $sanitizedId");
    } catch (e) {
      print("Error subscribing to user topic: $e");
    }
  }

  /// Unsubscribe user ID from FCM topic
  static Future<void> unsubscribeFromUserTopic(String userId) async {
    try {
      if (userId.isEmpty) return;

      final sanitizedId = userId.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');

      // On iOS, wait for APNs token before unsubscribing
      final apnsReady = await _ensureApnsTokenReady();
      if (!apnsReady) {
        print("Skipping unsubscription: APNs token unavailable");
        return;
      }

      await _firebaseMessaging.unsubscribeFromTopic(sanitizedId);
      print("Unsubscribed from FCM topic for user: $sanitizedId");
    } catch (e) {
      print("Error unsubscribing from user topic: $e");
    }
  }

  /// Handle notification interactions
  void setListeners() {
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print("Notification clicked in background: ${message.data}");
    });

    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
    );
  }

  /// Initialize push notifications (Foreground live notifications)
  void initPushNotification() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Received foreground message: ${message.notification?.title}");
      final notification = message.notification;
      if (notification == null) return;

      final imageUrl =
          notification.android?.imageUrl ?? notification.apple?.imageUrl;

      AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: 'basic_channel',
          title: notification.title,
          body: notification.body,
          bigPicture: imageUrl,
          largeIcon: imageUrl,
          notificationLayout: (imageUrl != null && imageUrl.isNotEmpty)
              ? NotificationLayout.BigPicture
              : NotificationLayout.Default,
          payload: message.data
              .map((key, value) => MapEntry(key, value.toString())),
        ),
      );
    });
  }
}