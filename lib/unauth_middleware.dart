import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import 'app_routes.dart';
import 'features/notifications/data/data_sources/fcm_remote_data_source.dart';
import 'features/notifications/data/repositories/push_message_repository_impl.dart';
import 'features/notifications/domain/use_cases/request_permission.dart';
import 'features/notifications/presentation/state_managers/message_notification/message_notification.dart';
import 'features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';


class UnauthMiddleware extends GetMiddleware{
  
  @override 
  RouteSettings? redirect(String? route){
    var signInStateManager = Get.find<SignInStateManager>();
  
   
    if(signInStateManager.state is SignInIsAuthenticated && route != Routes.HOME){
      return RouteSettings(name: Routes.HOME);
    }
    final MessageNotificationsStateManager messageNotificationsStateManager = Get.put(MessageNotificationsStateManager(RequestPermissionUseCase(PushRepositoryImpl(FcmRemoteDataSource()))));
 
    return null;
  }
}

