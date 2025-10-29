import 'dart:async';
import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/firebaseMessaging/firebase_api.dart';
import 'package:nubepagos/core/utils/show_notification/show_notification.dart';
import 'package:nubepagos/features/account/presentation/state_managers/account_state_manager.dart';
import 'package:nubepagos/features/notifications/data/data_sources/ws_remote_data_source.dart';
import 'package:nubepagos/features/notifications/data/models/push_message_model.dart';
import 'package:nubepagos/features/notifications/domain/entities/push_message.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/request_permission.dart';
import 'package:flutter/foundation.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';
import 'package:nubepagos/features/transaction/presentation/state_managers/transaction_state_manager.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import '../../../../../core/utils/localNotifications/localNotifications.dart';



class MessageNotificationsStateManager extends AppStateManager{
  final SignInStateManager signInStateManager = Get.find();
  final AccountStateManager accountStateManager = Get.find();
  final TransactionStateManager transactionStateManager = Get.find();
  
  WebSocketClientImpl webSocketClient = WebSocketClientImpl();
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  RequestPermissionUseCase requestPermissionUseCase;
  MessageNotificationsStateManager(this.requestPermissionUseCase);

  Future<bool> requestPermission()async{
    return await requestPermissionUseCase.call();
  }
  
 Future<void> preLoadFeatures()async{
    await accountStateManager.fetch(); 
    await transactionStateManager.fetchAll(); 
    try{
      final NotificationsStateManager notificationsStateManager = Get.find();
      await notificationsStateManager.fetchAll();
    }catch(e){
      print(e);
    }
   
  } 

  Future<void> initFCMNotifications()async{
    if(!kIsWeb){
      await LocalNotification.initialize(flutterLocalNotificationsPlugin);
    }
   
 
    
    FirebaseMessaging.onMessage.listen((RemoteMessage message)async {
      RemoteNotification? notification = message.notification;
      final notificationDetails = LocalNotification().getDetails();
      if (notification != null) {
        
      await preLoadFeatures();
      flutterLocalNotificationsPlugin.show(
          1, notification.title, notification.body, notificationDetails);
      if(kIsWeb){
        showNotification(PushMessage(title: notification.title,body: notification.body));
      }   
     
    }
  });

    FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);
  }


  void initWSNotifications()async{
    

    await webSocketClient.connect(signInStateManager.userModel!.idToken);
    webSocketClient.messages.listen((data)async{
      
       await preLoadFeatures();
       showNotification(data);
     
    });
  }
   
  Future<void> initNotifications()async{
    
    if(await requestPermission()){

      initFCMNotifications();
    }else{

      initWSNotifications(); 
    }
  }

  @override
  void onInit() async{

    initNotifications();
    
    super.onInit();
  }

 static Future<void> _handleBackgroundMessage(RemoteMessage message) async {
  RemoteNotification? notification = message.notification;
      print("HOLA DESDE UN HANDLE BACKGROUND DE NOTIFICATION STATE MANAGER ${notification!.title}");
 }

  
}
