

import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/response.dart';

import '../../domain/entities/push_message.dart';

class FcmRemoteDataSource {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<NotificationSettings> requestPermission() async {
    return await _messaging.requestPermission(
      alert: true, badge: true, sound: true,
      provisional: false,
    );
    
  }
  
  Future<Response> saveFCMToken(String token,String fcmToken)async{
    try{
     BaseUrl baseUrl = BaseUrl();
     baseUrl.addToHeader("Authorization", "Bearer $token");
     var response = await baseUrl.post("/api/notification/", jsonEncode({
      "FcmToken": fcmToken
     }));
     if(response.statusCode == 200){
       return Response(responseCode: response.statusCode);
     }
     return Response(responseCode: response.statusCode,failure: ServerFailure("Ha ocurrido un error al enviar el token de notificacion ${response.reasonPhrase}"));
    }catch(e){
         return Response(responseCode: 0,failure: ServerFailure("Upps! Ha ocurrido un error inesperado: \n $e"));
    }
  }

  Future<String?> getToken() =>  kIsWeb?  _messaging.getToken(vapidKey: "BHyXs3ra6gAXNvMcwFeJH6XwCaZd0VFOZjSTCmzFN86ucDyzeFa9MD0VsF1UKk65M58e5ebKnqS2H0FVyMgRpvA") : _messaging.getToken();

  Stream<PushMessage> onForegroundMessage() {
    return FirebaseMessaging.onMessage.map((RemoteMessage m) {
      return PushMessage(
        title: m.notification?.title,
        body: m.notification?.body,
        data: m.data,
      );
    });
  }
}
