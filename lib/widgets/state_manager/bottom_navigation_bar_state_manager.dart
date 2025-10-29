


import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';

import '../../features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';
import '../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class NavigationBarStateManager extends AppStateManager{
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  setCurrentIndex(int index){
  
     _currentIndex = index;
     update();

  }
  

  void  goToProfilePage(){
     setCurrentIndex(2);
    Get.toNamed(Routes.PROFILE);
  }

  Future<void> goToNotificationsPage()async{
     setCurrentIndex(1);
    final NotificationsStateManager notificationsStateManager = Get.find();
    await notificationsStateManager.goToNotificationsPage();

  }

  void goToHomePage(){
    setCurrentIndex(0);
    Get.toNamed(Routes.HOME);
  }
}