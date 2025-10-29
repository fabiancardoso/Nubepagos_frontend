import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/responses/card_response.dart';
import 'package:nubepagos/core/utils/json_to_generic_list/convert_json_to_generic_list.dart';
import 'package:nubepagos/features/card/data/models/Card_model.dart';


import '../../../../core/remote_server/base_url/base_url.dart';

abstract class CardDataSource {
  Future<CardResponse> fetchByAccountID(String token);
}

class CardDataSourceImpl implements CardDataSource{

  @override
  Future<CardResponse> fetchByAccountID(String token) async{
    try{
      BaseUrl baseUrl = BaseUrl();
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await  baseUrl.get("/api/card/");
      if(response.statusCode == 200){
       // print(response.body);
        return CardResponse(cards: fromJsonList<PaymentCardModel>(response.bodyBytes, PaymentCardModel.fromJson), responseCode: 200);
      }
      return CardResponse(responseCode: response.statusCode,failure: ServerFailure("Error: ${response.reasonPhrase}"));
    }catch(e){
      return CardResponse(responseCode: 0,failure: ServerFailure("Error: $e"));
    }
  }
}