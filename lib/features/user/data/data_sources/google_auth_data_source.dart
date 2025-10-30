import 'dart:convert';

import '../../../../core/error/failures.dart';
import '../../../../core/remote_server/base_url/base_url.dart';
import '../../../../core/responses/user_response.dart';
import '../../../../core/utils/google_auth_util.dart';
import '../../../../core/utils/user_fetcher.dart';


abstract class GoogleAuthDataSource {
  Future<UserResponse> authenticate();
  Future<UserResponse> signUp(String cuil);
  Stream<UserResponse> authStateChanges();
  Future<bool> signOut();
  Future<bool> deleteUser();
}

class GoogleAuthDataSourceImpl implements GoogleAuthDataSource{
   GoogleAuthUtil googleAuthUtil = GoogleAuthUtil();
   @override
  Future<UserResponse> authenticate() async{
    await googleAuthUtil.signIn();
    await googleAuthUtil.user!.reload();
    if(googleAuthUtil.user == null){
      return UserResponse(responseCode: 0,failure: ServerFailure("Upps! Ha ocurrido un error al iniciar sesión con Google."));
    }
    String? idToken = await googleAuthUtil.user!.getIdToken();
     if(idToken == null || idToken == ""){
         return UserResponse(
        failure: ServerFailure("Upps! ha ocurrido un error de autenticación"),
        responseCode: 0);
      }
    UserFetcher userFetcher = UserFetcher();
    
    return userFetcher.fetch(idToken!);
  }

   @override
   Future<UserResponse> signUp(String cuil) async{
    try{
      BaseUrl baseUrl = BaseUrl();
      try{
         googleAuthUtil.instance.currentUser!.reload(); 
         googleAuthUtil.signOut();
      }catch(e){

      }
      await  googleAuthUtil.signIn();
      if(googleAuthUtil.user == null){
         return UserResponse(
        failure: ServerFailure("Upps! ha ocurrido un error de autenticación: no se ha podido obtener el usuario."),
        responseCode: 0);
      }
      String? idToken = await googleAuthUtil.user!.getIdToken();
      if(idToken == null || idToken == ""){
         return UserResponse(
        failure: ServerFailure("Upps! ha ocurrido un error de autenticación"),
        responseCode: 0);
      }
      baseUrl.addToHeader('Authorization','Bearer $idToken');
      var response =  await baseUrl.post("/api/users/",jsonEncode({
        "name": googleAuthUtil.user!.displayName,
        "lastname": "",
        "email": googleAuthUtil.user!.email,
        "cuil": cuil,
        
      }));
      if(response.statusCode == 201){
         UserFetcher userFetcher = UserFetcher();
    
    return userFetcher.fetch(idToken!);
      }
      if(response.statusCode == 409){
        googleAuthUtil.signOut();
      }
      var body = jsonDecode(response.body);
      return UserResponse(
        failure: ServerFailure("${body["Error"]}"),
        responseCode: 0);
    }catch(e){
      googleAuthUtil.user!.delete();
      return UserResponse(
        failure: ServerFailure("$e 2"),
        responseCode: 0);
    }
  }
  @override
  Stream<UserResponse> authStateChanges() async*{
    late UserResponse userResponse;
    
    await for (var user in googleAuthUtil.authStateChanges){
      
      if(user == null){
        yield UserResponse(responseCode: 0);
      }else{
       String? idToken = await user.getIdToken();
       UserFetcher userFetcher = UserFetcher();
     
       if(idToken == null){
        yield UserResponse(responseCode: 0,failure: ServerFailure("missing token"));
       }
       try{
         userResponse = await userFetcher.fetch(idToken!);
       }catch(e){
         userResponse = UserResponse(responseCode: 0,failure: ServerFailure("$e"));
       }

       yield userResponse;
      }
    }
   
  }

  @override
  Future<bool> signOut() async{
    try{
    await googleAuthUtil.signOut();
    return true;
    }catch(e){
     return false;
    }
  }
  
  @override
  Future<bool> deleteUser() async{
    try{
      await googleAuthUtil.deleteUser();
      return true;
    }catch(e){
      print("$e");
      return false;
    }
  }
}