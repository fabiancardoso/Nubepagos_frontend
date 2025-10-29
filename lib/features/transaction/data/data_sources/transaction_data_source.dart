


import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/transaction_response.dart';
import 'package:nubepagos/core/utils/json_to_generic_list/convert_json_to_generic_list.dart';
import 'package:nubepagos/features/transaction/data/models/transaction_model.dart';


abstract class TransactionDataSource {
  Future<TransactionResponse> fetchAll(String token);
}


class TransactionDataSourceImpl implements TransactionDataSource{

  @override
  Future<TransactionResponse> fetchAll(String token) async{
    try{
       BaseUrl baseUrl = BaseUrl();
       baseUrl.addToHeader("Authorization", "Bearer $token");
       var response = await baseUrl.get("/api/transaction/");
      if(response.statusCode == 200){
        return TransactionResponse(responseCode: 200,transactions: fromJsonList(response.bodyBytes, TransactionModel.fromJson));
      }
      return TransactionResponse(responseCode: response.statusCode,failure: ServerFailure("${response.reasonPhrase}"));
    }catch(e){
      return TransactionResponse(responseCode: 0,failure: ServerFailure("$e"));
    }
  }

  
}