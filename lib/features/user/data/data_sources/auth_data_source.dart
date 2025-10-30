import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/core/utils/user_fetcher.dart';
import 'package:nubepagos/features/user/data/models/user_model.dart';
import '../../../../core/utils/auth_util.dart';


abstract class AuthDataSource {
  Future<UserResponse> signIn(String email,String password);
  Future<UserResponse> signUp(UserModel user);
  Stream<UserResponse> authStateChanges();
  Future<bool> signOut();
   Future<bool> deleteUser();
}

class AuthDataSourceImpl implements AuthDataSource{
  AuthUtil authUtil = AuthUtil();
  @override
  Future<UserResponse> signIn(String email,String password)async{
    try{
       BaseUrl baseUrl = BaseUrl();
      await authUtil.signInWithEmailAndPassword(email, password);
      String? idToken = await authUtil.currentUser!.getIdToken();
      baseUrl.addToHeader('Authorization','Bearer $idToken');
      var response =  await baseUrl.get("/api/users/");
      var body = utf8.decode(response.bodyBytes);
      var json = jsonDecode(body);
     
      return UserResponse(
        user: UserModel.fromJson(json, idToken!),
        responseCode: 200);
    }on FirebaseAuthException catch(e){
      return UserResponse(
        failure: ServerFailure("$e"),
        responseCode: 404);
    }
    catch(e){
      return UserResponse(
        failure: ServerFailure("$e"),
        responseCode: 0);
    }
  }

  @override
  Future<UserResponse> signUp(UserModel user) async{
    try{
      BaseUrl baseUrl = BaseUrl();
      await authUtil.createUserWithEmailAndPassword(user.email, user.password);
      await authUtil.signInWithEmailAndPassword(user.email, user.password);
      String? idToken = await authUtil.currentUser!.getIdToken();
      if(idToken == null || idToken == ""){
         return UserResponse(
        failure: ServerFailure("Upps! ha ocurrido un error de autenticación"),
        responseCode: 0);
      }
      baseUrl.addToHeader('Authorization','Bearer $idToken');
      var response =  await baseUrl.post("/api/users/",jsonEncode({
        "name": user.name,
        "lastname": user.lastname,
        "email": user.email,
        "cuil": user.cuil,
        
      }));
      if(response.statusCode == 201){
        
        UserFetcher userFetcher = UserFetcher();
    
    return userFetcher.fetch(idToken!);
      }
      if(response.statusCode == 409){
        await authUtil.signOut();
      }
      if(authUtil.currentUser != null) authUtil.currentUser!.delete();
      var body = jsonDecode(response.body);
      return UserResponse(
        failure: ServerFailure("${body["Error"]} "),
        responseCode: 0);
    }catch(e){
      if(authUtil.currentUser != null) authUtil.currentUser!.delete();
      print("$e");
      return UserResponse(
        failure: ServerFailure("$e 2"),
        responseCode: 0);
    }
  }
  @override
  Stream<UserResponse> authStateChanges() async*{
    late UserResponse userResponse;
    
    await for (var user in authUtil.authStateChanges){
      
      if(user == null){
        yield UserResponse(responseCode: 0);
      }else{
   
       String? idToken = await user.getIdToken();
       if(idToken == null){
         yield UserResponse(responseCode: 0);
       }
       UserFetcher userFetcher = UserFetcher();
    
      try{

         userResponse = await userFetcher.fetch(idToken!);
         
      }catch(e){
     
         yield UserResponse(responseCode: 0);
      }
       yield userResponse;
      }
    }
   
  }


  @override
  Future<bool> signOut() async{
    try{
    await authUtil.signOut();
    return true;
    }catch(e){
     return false;
    }
  }

   @override
  Future<bool> deleteUser() async{
    try{
      await authUtil.currentUser!.delete();
      return true;
    }catch(e){
      print("$e");
      return false;
    }
  }
}