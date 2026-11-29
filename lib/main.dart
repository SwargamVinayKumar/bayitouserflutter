import 'dart:io';

import 'package:bayitouser/pages/splash_page.dart';
import 'package:bayitouser/utils/custom_color.dart';
import 'package:bayitouser/utils/firebase_notification.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize notifications
  final notificationService = FireBaseNotification();
  await notificationService.initNotifications();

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
  // -----------------------------------

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: CustomColors.secondary,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Bayito',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(seedColor: CustomColors.primary),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}