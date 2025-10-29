import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/data/data_sources/auth_data_source.dart';
import 'package:nubepagos/features/user/domain/repositories/auth_repository.dart';

import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource authDataSource;
  AuthRepositoryImpl(this.authDataSource);

  @override
  Future<UserResponse> signIn(String email, String password)async {
    return await authDataSource.signIn(email, password);
  } 
  @override
  Future<UserResponse> signUp(UserModel user)async {
    return await authDataSource.signUp(user);
  }
  @override
  Stream<UserResponse> authStateChanges() {
    return authDataSource.authStateChanges();
  }
  @override
  Future<bool> signOut() {
    return authDataSource.signOut();
  }
   @override
  Future<bool> deleteUser() async{
    return await authDataSource.deleteUser();
  }
}