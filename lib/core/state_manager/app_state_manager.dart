import 'package:get/get_state_manager/get_state_manager.dart';
import '../states/states.dart';

abstract class AppStateManager extends GetxController{
  AppState state = InitialState();

   changeToLoadingState(){
    state = LoadingState();
    update();
  }
  changeToSuccessState(){
    state = SuccessState();
    update();
  }
  changeToErrorState(){
    state = ErrorState();
    update();
  }
  changeToInitialState(){
    state = InitialState();
    update();
  }

}