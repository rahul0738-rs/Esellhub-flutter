
import 'dart:developer';

import 'package:coll_proj/home_screen.dart';
import 'package:coll_proj/map.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'splashScreen1.dart';

@pragma('vm:entry-point')
Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBKfvQ5F3c-qb1lkD-XXXhATWqxL0KwKvM",
      appId: "1:292426477303:android:aad9809c81c4ac9626adf2",
      messagingSenderId: "292426477303",
      projectId: "esellhub-caecd"
    )
  );
  log("Handling background message: ${message.messageId}");
  log("Background message data: ${message.data}");
  log("Background message notification: ${message.notification?.title} - ${message.notification?.body}");
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options:const  FirebaseOptions(apiKey: "AIzaSyBKfvQ5F3c-qb1lkD-XXXhATWqxL0KwKvM", appId:  "1:292426477303:android:aad9809c81c4ac9626adf2", messagingSenderId: "292426477303", projectId: "esellhub-caecd")
  );
   FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  
  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomeScreen(),
    );
  }
}