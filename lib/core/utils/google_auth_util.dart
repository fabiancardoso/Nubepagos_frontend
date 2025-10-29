
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/utils.dart';

import 'package:google_sign_in/google_sign_in.dart';

import 'package:flutter/foundation.dart';



class GoogleAuthUtil {
  final googleSignIn = GoogleSignIn.instance;
  final instance = FirebaseAuth.instance;
  User? _user;
  User? get user => _user;
  GoogleAuthUtil(){
    _user = null;
  }
  Stream<User?> get authStateChanges => instance.authStateChanges();
  void listenChanges(void Function() onChange)async{
    Stream<User?> user = instance.userChanges();
    user.listen((event){
      _user = event;
      if(_user != null){
        onChange.call();
      }
    });
  }

  Future<void> saveCredential(GoogleSignInAuthentication authentication,GoogleSignInClientAuthorization authorizationClient)async{
    final credential = GoogleAuthProvider.credential(
      accessToken: authorizationClient.accessToken,
      idToken: authentication.idToken
    );

    await instance.signInWithCredential(credential);
    _user = instance.currentUser;

  }

  Future<void> deleteUser()async{
    await _user!.delete();
    _user = null;
    googleSignIn.disconnect();
    googleSignIn.signOut();
    instance.signOut();
  }

  Future signIn()async{
    if(kIsWeb){
      await webSignIn();
      return;
    }
    await mobileSignIn();
  }

  Future<void> mobileSignIn()async{
    GoogleSignInAccount? googleUser;
    try{
     await googleSignIn.initialize(
        serverClientId: "180163541328-lu1gvdl5ir44trhu89ahtpklmrq6oq6f.apps.googleusercontent.com"
      );
      googleUser = await googleSignIn.authenticate();
    }catch(e){
      print("ERROR AL INICIAR SESION CON GOOGLE EN ANDROID: $e");
      googleUser = null;
    }
    if(googleUser == null) return;
    GoogleSignInClientAuthorization? authorizationClient = await googleUser.authorizationClient.authorizationForScopes(["email","profile"]);
    if(authorizationClient == null) return;
    saveCredential(googleUser.authentication,authorizationClient);
  }

  Future<void> webSignIn()async{
    try{
     final GoogleAuthProvider googleAuthProvider = GoogleAuthProvider();
     googleAuthProvider.setCustomParameters({"prompt":"select_account"});
     final UserCredential userCredential = await FirebaseAuth.instance.signInWithPopup(googleAuthProvider);
     _user = userCredential.user;
    }catch(e){
      print("Error al iniciar sesion en web: $e");
    }
  }

  Future<int> initUser()async{
    if(instance.currentUser != null){
      instance.currentUser!.reload();
      instance.currentUser!.uid;
    }
    if(_user == null){
      googleSignIn.disconnect();
      googleSignIn.signOut();
    }
    return _user == null? 0:1;
  }
  Future<void> signOut()async{
    await instance.signOut();
  }
  

}