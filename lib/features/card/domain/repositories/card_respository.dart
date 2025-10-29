

import 'package:nubepagos/core/responses/card_response.dart';

abstract class CardRespository {
  Future<CardResponse> fetchByAccountID(String token);
}

