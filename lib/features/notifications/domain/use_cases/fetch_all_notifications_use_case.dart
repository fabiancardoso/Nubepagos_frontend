

import "../../../../core/responses/notification_respose.dart";
import 'package:nubepagos/features/notifications/domain/repositories/notification_repository.dart';

class FetchAllNotificationsUseCase {
  NotificationRepository repository;
  FetchAllNotificationsUseCase(this.repository);

  Future<NotificationResponse> call(String token)async{
    NotificationResponse response = await repository.fetchAll(token);
    if(response.failure == null && response.notifications != null){
        response.notifications!.sort((a,b)=>b.date!.compareTo(a.date!));
    }
    response.countOfunreadNotifications = _countUnreadNotifications(response);
    return response;
  }

  int _countUnreadNotifications(NotificationResponse response){
    int countOfunreadNotifications = 0;
     if(response.notifications != null){
      for(var notification in response.notifications!){
        if(!notification.isRead!){
          countOfunreadNotifications +=1;
        }
      }
    }
    return countOfunreadNotifications;
  }
}