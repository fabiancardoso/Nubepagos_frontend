import '../../../../core/responses/user_response.dart';
import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserResponse> signIn(String email,String password);
  Future<UserResponse> signUp(UserModel user);
  Stream<UserResponse> authStateChanges();
  Future<bool> signOut();
  Future<bool> deleteUser();
}