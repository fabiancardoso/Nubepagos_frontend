import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/widgets/app_brand/app_brand.dart';

import '../../features/notifications/presentation/widgets/notifications_badge/notifications_badge.dart';
import '../navigation_item/navigation_item.dart';
import '../state_manager/bottom_navigation_bar_state_manager.dart';

class TabletAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TabletAppBar({super.key});

  @override
  Widget build(BuildContext context) {
     NavigationBarStateManager navigationBarStateManager = Get.find();
    return AppBar(
      title: AppBrand(),
      centerTitle: true,
      actions: [
         NavigationItem(
                  isSelected: navigationBarStateManager.currentIndex == 1,
                 onPressed: ()async{
                  
                  await navigationBarStateManager.goToNotificationsPage();
                 },
                label: "Notificaciones", child: NotificationsBadge(),)
      ],
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}