
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';

import '../../../data/data_sources/notifications_remote_data_source.dart';
import '../../../data/repositories/notification_repository_impl.dart';
import '../../../domain/use_cases/fetch_all_notifications_use_case.dart';
import '../../../domain/use_cases/mark_last_seen_use_case.dart';

class NotificationsBadge extends StatefulWidget {
  NotificationsBadge({super.key,this.isActive = false});
  bool isActive;

  @override
  State<NotificationsBadge> createState() => _NotificationsBadgeState();
}

class _NotificationsBadgeState extends State<NotificationsBadge> {
  @override
  Widget build(BuildContext context) {
    final NotificationsStateManager notificationsStateManager = Get.put(NotificationsStateManager(FetchAllNotificationsUseCase(NotificationRepositoryImpl(NotificationsRemoteDataSourceImpl())), MarkLastSeenUseCase(NotificationRepositoryImpl(NotificationsRemoteDataSourceImpl()))));
    return GetBuilder<NotificationsStateManager>(
      init: notificationsStateManager,
      builder: (_) {
        return Badge(
          isLabelVisible: notificationsStateManager.countOfunreadNotifications > 0,
          label: notificationsStateManager.countOfunreadNotifications > 0? Text("${notificationsStateManager.countOfunreadNotifications}") : null,
          child: IconButton(onPressed: ()async{
            await notificationsStateManager.goToNotificationsPage();
           
          }, icon: Icon(Icons.notifications,
           color: widget.isActive? Colors.indigoAccent : Colors.white,
          )),
        
        );
      }
    );
  }
}