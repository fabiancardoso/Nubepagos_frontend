

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/core/states/states.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';
import 'package:nubepagos/features/notifications/presentation/widgets/notification_list_tile/notification_list_tile.dart';

class NotificationsListView extends StatefulWidget {
  const NotificationsListView({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
  final double leftPadding;
  final double rightPadding;
  @override
  State<NotificationsListView> createState() => _NotificationsListViewState();
}

class _NotificationsListViewState extends State<NotificationsListView> {
  @override
  Widget build(BuildContext context) {
    final NotificationsStateManager notificationsStateManager = Get.find();
    return GetBuilder<NotificationsStateManager>(
      init: notificationsStateManager,
      builder: (_){
       if(notificationsStateManager.state is LoadingState){
         return Center(child: CircularProgressIndicator());
       }
       if(notificationsStateManager.notifications!.isEmpty){
         return Center(
          child: Text("No hay notificaciones"),
         );
       }
       return ListView(
        children: [
          Padding(
            padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
            child: Column(
              spacing: 20,
              children: [
                ListTile(
                  title: Text("Notificaciones",
                   style: GoogleFonts.montserrat(
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                   ),
                  ),
                ),
                Column(
                  children: notificationsStateManager.notifications!.map((notification){
                    return NotificationListTile(notification: notification);
                  }).toList(),
                ),
              ],
            ),
          )
        ],
       );
    });
  }
}