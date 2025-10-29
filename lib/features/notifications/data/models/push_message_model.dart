

import 'package:nubepagos/features/notifications/domain/entities/push_message.dart';

class PushMessageModel extends PushMessage{
  PushMessageModel({super.title,super.body,super.data,super.isRead,super.timeAgo,super.date});

  factory PushMessageModel.fromJson(json){
    return PushMessageModel(
       title: json["Title"],
       body: json["Body"],
       data: json["Data"]?? {},
       isRead: bool.parse(json["IsRead"].toString()),
       timeAgo: json["TimeAgo"].toString(),
       date: DateTime.parse(json["Date"])
    );
  }
}