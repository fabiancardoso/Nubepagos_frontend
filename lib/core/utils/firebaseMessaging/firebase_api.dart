import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class FireBaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> initNotifications() async {
    await _firebaseMessaging.requestPermission();
    final fCmToken = kIsWeb? await _firebaseMessaging.getToken(vapidKey: "BHyXs3ra6gAXNvMcwFeJH6XwCaZd0VFOZjSTCmzFN86ucDyzeFa9MD0VsF1UKk65M58e5ebKnqS2H0FVyMgRpvA") : await _firebaseMessaging.getToken();
     initPushNotifications();

    return fCmToken;
   
  }

  void handleMessage(RemoteMessage? message) {
    if (message != null){
       Get.toNamed("/notifications",arguments: message);
    }

   
  }

  Future initPushNotifications() async {

    FirebaseMessaging.instance.getInitialMessage().then((handleMessage));

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  }
}
