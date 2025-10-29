
import 'package:get/get.dart';
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/responses/card_response.dart';
import 'package:nubepagos/core/state_manager/app_state_manager.dart';
import 'package:nubepagos/core/utils/handle_failure.dart';
import 'package:nubepagos/features/card/data/models/Card_model.dart';
import 'package:nubepagos/features/card/domain/entities/payment_card.dart';
import 'package:nubepagos/features/card/domain/use_cases/get_card_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';

class CardStateManager extends AppStateManager{
  List<PaymentCardModel>? cards;
  bool visibleCardData = false;
  bool visibleCvv = false;
  GetCardUseCase getCardUseCase;
  final SignInStateManager signInStateManager = Get.find();
  CardStateManager(this.getCardUseCase);

  Future<void> fetchAll()async{
    changeToLoadingState();
    String? token = signInStateManager.userModel!.idToken;
    CardResponse cardResponse = await getCardUseCase.call(token);
    if(cardResponse.failure != null){
      reportFailure(cardResponse.failure!);
      return changeToErrorState();
    }
    cards = cardResponse.cards;
    changeToSuccessState();
  }

  
}