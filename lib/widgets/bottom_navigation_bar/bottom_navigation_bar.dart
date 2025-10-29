import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notifications_badge/notifications_badge.dart';
import 'package:nubepagos/features/user/presenation/widgets/user_avatar/user_avatar.dart';
import 'package:nubepagos/widgets/state_manager/bottom_navigation_bar_state_manager.dart';

import '../../features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class AppBottomNavigationBar extends StatefulWidget {
  const AppBottomNavigationBar({super.key});

  @override
  State<AppBottomNavigationBar> createState() => _AppBottomNavigationBarState();
}

class _AppBottomNavigationBarState extends State<AppBottomNavigationBar> {
  final NavigationBarStateManager navigationBarStateManager = Get.find();
  
  @override
  Widget build(BuildContext context) {
  
    return GetBuilder<NavigationBarStateManager>(
      init: navigationBarStateManager,
      builder: (_) {
        if(navigationBarStateManager.state is LoadingState){
          return SizedBox();
        }
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          enableFeedback: true,
          selectedItemColor: Colors.indigoAccent,
          unselectedItemColor: Colors.white,
          backgroundColor: Colors.black,
          currentIndex: navigationBarStateManager.currentIndex,
          onTap: (index){
            switch(index){
              case 0: navigationBarStateManager.goToHomePage();
                     break;
              case 1: navigationBarStateManager.goToNotificationsPage();
                      break;
              case 2: navigationBarStateManager.goToProfilePage();
                      break;       
            }
          },
          items: [
          BottomNavigationBarItem(icon: navigationBarStateManager.currentIndex == 0? Icon(Icons.home) : Icon(Icons.home,
           color: Colors.white,
          ),
           label: "Home"
          ),
          BottomNavigationBarItem(icon: AbsorbPointer(
            absorbing: true,
            child: NotificationsBadge(
              isActive: navigationBarStateManager.currentIndex == 1 ,
            ),
          ),
           label: "Notificaciones"
          ),
          BottomNavigationBarItem(icon: AbsorbPointer(
            absorbing: true,
            child: UserAvatar()),
           label: "Perfil"
          )
        
        ]);
      }
    );
  }
}