
import 'package:nubepagos/core/responses/response.dart';
import 'package:nubepagos/features/card/data/models/Card_model.dart';
import 'package:nubepagos/features/card/domain/entities/payment_card.dart';

class CardResponse extends Response{
  List<PaymentCardModel>? cards;
  CardResponse({this.cards,required super.responseCode,super.failure});
}