

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/notifications/data/models/push_message_model.dart';
import 'package:nubepagos/features/notifications/domain/entities/push_message.dart';

class NotificationListTile extends StatefulWidget {
  const NotificationListTile({super.key,required this.notification});
  final PushMessageModel notification;
  @override
  State<NotificationListTile> createState() => _NotificationListTileState();
}

class _NotificationListTileState extends State<NotificationListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      visualDensity: VisualDensity.compact,
      title: Text(widget.notification.title!),
      subtitle: Column(
        mainAxisSize: MainAxisSize.min ,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(widget.notification.body!,
            style: GoogleFonts.montserrat(
              fontSize: 14
            ),
           ),
           Text(widget.notification.timeAgo!,
            style: GoogleFonts.montserrat(
              fontSize: 11
            ),
           )
        ],
      ),
      trailing:  Icon(Icons.brightness_1,
      size: 15,
        color: widget.notification.isRead!? const Color.fromARGB(55, 83, 109, 254) : Colors.indigoAccent,
      ),
    );
  }
}