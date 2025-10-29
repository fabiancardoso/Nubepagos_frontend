

import 'package:get/get.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/responses/notification_respose.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/fetch_all_notifications_use_case.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/mark_last_seen_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

import '../../../data/models/push_message_model.dart';

class NotificationsStateManager extends AppStateManager{
  List<PushMessageModel>? notifications;
   final SignInStateManager signInStateManager = Get.find();
  int countOfunreadNotifications = 0;
  FetchAllNotificationsUseCase fetchAllNotificationsUseCase;
  MarkLastSeenUseCase markLastSeenUseCase;
  NotificationsStateManager(this.fetchAllNotificationsUseCase,this.markLastSeenUseCase);

   @override
  void onInit() async{
    await fetchAll();
    super.onInit();
  }

  Future<void> fetchAll()async{
    changeToLoadingState();
   
    NotificationResponse response = await fetchAllNotificationsUseCase.call(signInStateManager.userModel!.idToken);
    if(response.failure != null){
      reportFailure(response.failure!);
      return changeToErrorState();
    }
    notifications = response.notifications;
    countOfunreadNotifications = response.countOfunreadNotifications;
    changeToSuccessState(); 

  }

  Future<void> markLastSeen()async{
    int response = await markLastSeenUseCase.call(signInStateManager.userModel!.idToken);
    if(response == 201){
      countOfunreadNotifications = 0;
      update();
    }
  }
  
  Future<void> goToNotificationsPage()async{
    await markLastSeen();  
    await fetchAll();
    Get.toNamed(Routes.NOTIFICATIONS);
  }
  

}