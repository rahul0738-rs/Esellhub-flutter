import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:coll_proj/home_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FirebaseMessaging messaging = FirebaseMessaging.instance;

  static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  AndroidNotificationChannel? channel;

  void requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      sound: true,
      badge: true,
      carPlay: false,
      provisional: false,
      announcement: false,
      criticalAlert: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log("User Granted Permission");
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      log("User Provisional Granted Permission");
    } else {
      Future.delayed(const Duration(seconds: 2), () {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
      });
    }
  }

  Future<String> getDeviceToken() async {
    String? token = await messaging.getToken();
    log("Device Token: $token");
    return token ?? '';
  }

  void initLocalNotification(BuildContext context) async {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();

    final InitializationSettings initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      },
    );

    // Channel creation
    channel = const AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel!);
  }

  void firebaseInit(BuildContext context) {
    FirebaseMessaging.onMessage.listen((message) {
      RemoteNotification? notification = message.notification;

      if (notification != null && Platform.isAndroid) {
        log("Notification Title: ${notification.title}");
        log("Notification Body: ${notification.body}");
        showNotification(message);
      }
    });
  }

  Future<void> showNotification(RemoteMessage message) async {
    if(channel== null){
      log("channel are not initialized");
    }
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      channel!.id,
      channel!.name,
      channelDescription: channel!.description,
      importance: Importance.high,
      priority: Priority.high,
    );

    DarwinNotificationDetails iosDetails = const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      0,
      message.notification!.title,
      message.notification!.body,
      notificationDetails,
      payload: "data",
    );
  }

  Future<void> setUpInteractMessage(BuildContext context) async {
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handlerMessage(context, message);
    });

    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        handlerMessage(context, message);
      }
    });
  }

   Future<void> handlerMessage(BuildContext context, RemoteMessage message) async {
    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
  }
}

 