import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/account_response.dart';
import 'package:nubepagos/core/utils/encrypter.dart';
import 'package:nubepagos/core/utils/json_to_generic_list/convert_json_to_generic_list.dart';
import '../models/account_model.dart';

abstract class AccountDataSource {
  Future<AccountResponse> fetch(String token);

}



class AccountDataSourceImpl implements AccountDataSource{
  @override
  Future<AccountResponse> fetch(String token) async{
  final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
   try{
     BaseUrl baseUrl = BaseUrl();
    baseUrl.addToHeader("Authorization", "Bearer $token");
    var response = await baseUrl.get("/api/account/");
    if(response.statusCode == 200){
    var body = response.body;
    var json = jsonDecode(body);
    String data = Encrypter.AESDecrypt(json["Data"],secretKey);
    List<int> bytes = utf8.encode(data);
    return AccountResponse(accounts: fromJsonList<AccountModel>(bytes, AccountModel.fromJson),responseCode: response.statusCode);
    }
    return AccountResponse(responseCode: response.statusCode,failure: ServerFailure("Upps! ha ocurrido un error ${response.statusCode}. ${response.reasonPhrase}"));
   }catch(e){
     return AccountResponse(responseCode: 0,failure: ServerFailure("Upps! ha ocurrido un error.\n $e."));
   }


  }

}