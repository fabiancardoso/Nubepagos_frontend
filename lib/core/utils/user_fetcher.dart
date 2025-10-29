

import 'dart:convert';

import '../../features/user/data/models/user_model.dart';
import '../error/failures.dart';
import '../remote_server/base_url/base_url.dart';
import '../responses/user_response.dart';

class UserFetcher {

  Future<UserResponse> fetch(String idToken)async{
    try{
      BaseUrl baseUrl = BaseUrl();
     baseUrl.addToHeader('Authorization','Bearer $idToken');
      var response =  await baseUrl.get("/api/users/");
     
     
      if(response.statusCode == 200){
       var body = utf8.decode(response.bodyBytes);
      var json = jsonDecode(body);
      return UserResponse(
        
        user: UserModel.fromJson(json, idToken),
        responseCode: 200);
      }
      return UserResponse(responseCode: response.statusCode);  
    }catch(e){
      return UserResponse(responseCode: 0,failure: ServerFailure("$e"));  
    }
  }
}