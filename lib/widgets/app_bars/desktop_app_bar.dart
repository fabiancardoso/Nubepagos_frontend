import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notifications_badge/notifications_badge.dart';
import 'package:nubepagos/features/user/presenation/widgets/user_avatar/user_avatar.dart';
import 'package:nubepagos/widgets/app_brand/app_brand.dart';
import 'package:nubepagos/widgets/navigation_item/navigation_item.dart';
import 'package:nubepagos/widgets/state_manager/bottom_navigation_bar_state_manager.dart';

class DesktopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DesktopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    NavigationBarStateManager navigationBarStateManager = Get.find();
    return GetBuilder<NavigationBarStateManager>(
      init: navigationBarStateManager,
      builder: (_) {
        return AppBar(
          backgroundColor: Colors.black,
          title: AppBrand(),
          leading: Icon(null),
          clipBehavior: Clip.hardEdge,
   
          actions: [
           
            Row(
              
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: 30,
              children: [
                NavigationItem(
                  isSelected: navigationBarStateManager.currentIndex == 0,
                  onPressed: () {
                   
                  navigationBarStateManager.goToHomePage();
                  }
                  ,label: "Home", child: Icon(Icons.home)),
                NavigationItem(
                  isSelected: navigationBarStateManager.currentIndex == 1,
                 onPressed: ()async{
                  
                  await navigationBarStateManager.goToNotificationsPage();
                 },
                label: "Notificaciones", child: NotificationsBadge(),),
                NavigationItem(
                  isSelected: navigationBarStateManager.currentIndex == 2,
                  onPressed: (){
                    navigationBarStateManager.goToProfilePage();
                  }
                  ,label: "", child: UserAvatar(),)
              ],
            ),
            Gap(20)
          ],
        );
      }
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}