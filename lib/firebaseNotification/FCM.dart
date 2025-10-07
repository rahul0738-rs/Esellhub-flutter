import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';

class FcmOperation {
  static void firebaseInit() {
    FirebaseMessaging.onMessage.listen((message) {
      log("title ${message.notification!.title}");
      log("Body ${message.notification!.body}");
    });
  }
}
