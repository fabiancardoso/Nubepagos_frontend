
import 'package:firebase_auth/firebase_auth.dart';



class AuthUtil {
  final _instance = FirebaseAuth.instance;

  User? get currentUser => _instance.currentUser;

  Stream<User?> get authStateChanges => _instance.authStateChanges();

  Future<void> signInWithEmailAndPassword(String email,String password)async{
    final UserCredential userCredential = await _instance.signInWithEmailAndPassword(email: email, password: password);
    
  }

  Future<void> createUserWithEmailAndPassword(String email,String password)async{
    await _instance.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut()async{
    await _instance.signOut();
  }
}