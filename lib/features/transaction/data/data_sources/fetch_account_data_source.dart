
import 'dart:convert';
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/account_user_response.dart';
import 'package:nubepagos/features/transaction/data/models/account_user_model.dart';

abstract class FetchAccountDataSource {
  Future<AccountUserResponse> fetchByIdentifier(String identifier,String token);
}


class FetchAccountDataSourceImpl implements FetchAccountDataSource{
  @override
  Future<AccountUserResponse> fetchByIdentifier(String identifier,String token)async {
    try{
      BaseUrl baseUrl = BaseUrl();
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await baseUrl.get("/api/account/search?identifier=$identifier");
      
      if(response.statusCode == 200){
         return _handleResponseWithStatusOk(response.bodyBytes);
      }
      return AccountUserResponse(responseCode: response.statusCode,failure: ServerFailure("Error with status code ${response.statusCode}. \n ${response.reasonPhrase}"));

    }catch(e){
     return AccountUserResponse(responseCode: 0,failure: ServerFailure("Error. \n $e"));
    }
  }

  AccountUserResponse _handleResponseWithStatusOk(dynamic body){
    var bodyBytes = utf8.decode(body);
    var json = jsonDecode(bodyBytes);
    return AccountUserResponse(responseCode: 200,accountUser: AccountUserModel.fromJson(json));
  }
} 