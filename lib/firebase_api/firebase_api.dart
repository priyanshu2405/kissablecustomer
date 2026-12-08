
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_storage/get_storage.dart';

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  // final DashBoardController dashBoardController = Get.find();
  final _box = GetStorage();
  static const String _tokenKey = "fcm_token";

  Future<void> initialize() async {
    // Initialize Firebase
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );

    // Request permissions
    await _requestPermissions();

    // Initialize local notifications
    await _initializeLocalNotifications();

    // Get FCM token with retry logic
    String? token = await _getFcmTokenWithRetry();

    // Save token


    if (token != null) {
      // await AppPrefService.setFcmToken(fcmToken: token);
      await _box.write(_tokenKey, token);
    }

    // Handle token refresh
    _firebaseMessaging.onTokenRefresh.listen((newToken) async {
      debugPrint("🔄 New FCM Token: $newToken");
      await _box.write(_tokenKey, newToken);
      // await AppPrefService.setFcmToken(fcmToken: newToken);
    });

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Handle background message taps
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessageTap);

    // Handle app launch from terminated state
    RemoteMessage? initialMessage =
        await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _showLocalNotification(initialMessage); // optional
      // _onNotificationTapped(
      //   NotificationResponse(
      //     id: initialMessage.hashCode,
      //     payload: jsonEncode({
      //       "screen": initialMessage.data['screen'] ?? "home",
      //       ...initialMessage.data
      //     }),
      //     notificationResponseType:
      //     NotificationResponseType.selectedNotification,
      //   ),
      // );
    }
  }

  // Request notification permissions
  static Future<void> _requestPermissions() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission');
      debugPrint('✅ User granted permission');
      if (Platform.isIOS) {
        String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        debugPrint('📱 APNs Token: $apnsToken');
      }
    } else {
      debugPrint('User declined or has not accepted permission');
    }
  }

  // Initialize local notifications
  static Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
    // AndroidInitializationSettings('@drawable/ic_launcher_foreground');
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings: initSettings,
      // onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Create notification channel for Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  // Handle foreground messages
  static void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Received foreground message: ${message.messageId}');

    // Show local notification
    _showLocalNotification(message);
  }

  // Handle background message taps
  static void _handleBackgroundMessageTap(RemoteMessage message) {
    debugPrint('Message tapped: ${message.messageId}');

    // Navigate to specific screen based on message data
    if (message.data.containsKey('screen')) {
      // Handle navigation here
      debugPrint('Navigate to: ${message.data['screen']}');
    }
  }

  // Show local notification with custom background color
  static Future<void> _showLocalNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription:
              'This channel is used for important notifications.',
          importance: Importance.high,
          priority: Priority.high,
          showWhen: false,
          icon: "@mipmap/ic_launcher",
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    final payloadData = {
      "screen": message.data['screen'] ?? "home",
      "title": message.notification?.title ?? "New Message",
      "body": message.notification?.body ?? "You have a new message",
      ...message.data, // merge other fields if present
    };

    await _localNotifications.show(
      id: message.hashCode,
      title: message.notification?.title ?? 'New Message',
      body: message.notification?.body ?? 'You have a new message',
      notificationDetails: platformDetails,
      payload: jsonEncode(payloadData),
    );
  }

  // static void _onNotificationTapped(NotificationResponse response) {
  //   if (response.payload != null && response.payload!.isNotEmpty) {
  //     final data = jsonDecode(response.payload!);
  //     debugPrint('Notification tapped with data: $data');
  //
  //     final targetScreen = data['screen'] ?? "home";
  //
  //     if (targetScreen == "home") {
  //       final dashBoardController = Get.find<DashBoardController>();
  //       dashBoardController.selectedIndex.value = 0;
  //     } else {
  //       debugPrint("Navigate to: $targetScreen");
  //     }
  //   } else {
  //     debugPrint('Notification tapped but payload was empty');
  //     Get.to(() => HomeScreen());
  //   }
  // }



  // Get FCM token with retry
  static Future<String?> _getFcmTokenWithRetry({int maxRetries = 3}) async {
    for (int i = 0; i < maxRetries; i++) {
      try {
        final token = await _firebaseMessaging.getToken();
        if (token != null) {
          debugPrint("✅ FCM Token: $token");
          return token;
        }
      } catch (e) {
        debugPrint("⚠️ FCM token attempt ${i + 1}/$maxRetries failed: $e");
        if (i < maxRetries - 1) {
          await Future.delayed(Duration(seconds: (i + 1) * 3));
        }
      }
    }
    debugPrint("❌ Could not get FCM token after $maxRetries attempts. Continuing without push notifications.");
    return null;
  }

  // Get FCM token
  static Future<String?> getToken() async {
    return await _firebaseMessaging.getToken();
  }
}