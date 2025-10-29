

import 'package:get/get.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/firebaseMessaging/firebase_api.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/get_fcm_token.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/save_fcm_token.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class GetFcmTokenStateManager extends AppStateManager {
  String? fcmToken;
  FireBaseApi fireBaseApi = FireBaseApi();
  GetFcmTokenUseCase getFcmTokenUseCase;
  SaveFcmTokenUseCase saveFcmTokenUseCase; 
  GetFcmTokenStateManager(this.getFcmTokenUseCase,this.saveFcmTokenUseCase);
  @override
  void onInit() async{
    await getFcmToken();
    await saveFCMToken();
    super.onInit();
  }

  Future<void> getFcmToken()async{
    String? token = await fireBaseApi.initNotifications();
    if(token != null){
      fcmToken = token;
      print("fcmToken: $token");
    }else{
      print("Ha ocurrido un error");
    }
    update();
  }

  Future<void> saveFCMToken()async{
    if(fcmToken == null) return;
    final SignInStateManager signInStateManager = Get.find();
    if(signInStateManager.userModel == null) return;
    var response = await saveFcmTokenUseCase.call(signInStateManager.userModel!.idToken,fcmToken!);
    if(response.failure != null){
      return reportFailure(response.failure!);
      
    }

  }
}