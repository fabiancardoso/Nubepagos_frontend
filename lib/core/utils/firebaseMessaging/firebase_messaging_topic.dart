import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class FireBaseApiTopic {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<String> subscribeTopic() async {
    await _firebaseMessaging.requestPermission();
    final fCmToken = await _firebaseMessaging.getToken();
     initPushNotifications();

    return fCmToken.toString();
   
  }

  void handleMessage(RemoteMessage? message) {
    if (message == null) return;

    Get.toNamed("/notifications");
  }

  Future initPushNotifications() async {

    FirebaseMessaging.instance.getInitialMessage().then((handleMessage));

    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  }
}
