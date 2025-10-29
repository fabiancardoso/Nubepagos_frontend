
import 'dart:convert';

import 'package:nubepagos/core/remote_server/base_url/base_url.dart';

import 'package:nubepagos/core/utils/google_auth_util.dart';

import '../../../../core/utils/auth_util.dart';

abstract class DeleteAccountDataSource {
  Future<int> delete(String token);
}


class DeleteAccountDataSourceImpl implements DeleteAccountDataSource{
   AuthUtil authUtil = AuthUtil();
   GoogleAuthUtil googleAuthUtil = GoogleAuthUtil();
  @override
  Future<int> delete(String token) async{
    try{
      BaseUrl baseUrl = BaseUrl();
     
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await baseUrl.delete("/api/users/",jsonEncode({}));
      if(response.statusCode == 200){
        authUtil.currentUser!.reload();
        if(authUtil.currentUser != null){
           await Future.delayed(const Duration(seconds: 8),()async{
                  authUtil.currentUser!.delete();
                              });
         
        }else{

          googleAuthUtil.instance.currentUser!.reload();
          if(googleAuthUtil.user != null){
             await Future.delayed(const Duration(seconds: 8),()async{
                  authUtil.currentUser!.delete();
                              });
          }else{
         
          }
        }
      }
      return response.statusCode;
    }catch(e){
      return 0;
    }
  }
}