import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class LocalNotification {
  static Future initialize(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    var androidInitialize =
        new AndroidInitializationSettings('@mipmap/ic_launcher');
    var iosInitialize = DarwinInitializationSettings();
    var initializationSettings =
        InitializationSettings(iOS: iosInitialize, android: androidInitialize);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  NotificationDetails getDetails(){
    
    DarwinNotificationDetails iOSdetails = DarwinNotificationDetails(
      sound: 'default',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails("2", "flutterEmbedding",
            importance: Importance.max, priority: Priority.high);
    return NotificationDetails(
      android: androidDetails,
      iOS: iOSdetails,
    );
  }

  
  
}
