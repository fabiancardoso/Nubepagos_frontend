

import 'package:nubepagos/core/responses/card_response.dart';
import 'package:nubepagos/features/card/domain/repositories/card_respository.dart';

class GetCardUseCase {
  CardRespository repository;
  GetCardUseCase(this.repository);
  Future<CardResponse> call(String token)async{
    return await repository.fetchByAccountID(token);
  }
}