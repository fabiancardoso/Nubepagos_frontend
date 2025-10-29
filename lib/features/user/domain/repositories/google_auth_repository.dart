import '../../../../core/responses/user_response.dart';

abstract class GoogleAuthRepository{
  Future<UserResponse> authenticate();
  Future<UserResponse> signUp(String cuil);
  Stream<UserResponse> authStateChanges();
  Future<bool> signOut();
  Future<bool> deleteUser();
}