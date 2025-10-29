
import 'package:nubepagos/core/responses/response.dart';
import 'package:nubepagos/features/notifications/data/models/push_message_model.dart';

class NotificationResponse extends Response{
  List<PushMessageModel>? notifications;
  int countOfunreadNotifications;
  NotificationResponse({this.notifications,required super.responseCode,super.failure,this.countOfunreadNotifications = 0});
}