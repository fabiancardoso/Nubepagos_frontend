import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/data/data_sources/google_auth_data_source.dart';

import '../../domain/repositories/google_auth_repository.dart';

class GoogleAuthRepositoryImpl implements GoogleAuthRepository{
  final GoogleAuthDataSource remoteDataSource;
  GoogleAuthRepositoryImpl(this.remoteDataSource);
  @override
  Future<UserResponse> authenticate() async{
    return await remoteDataSource.authenticate();
  }
  @override
  Future<UserResponse> signUp(String cuil) {
    return remoteDataSource.signUp(cuil);
  }

  @override
  Stream<UserResponse> authStateChanges() {
    return remoteDataSource.authStateChanges();
  }
  @override
  Future<bool> signOut() {
   return remoteDataSource.signOut();
  }
  @override
  Future<bool> deleteUser() async{
    return await remoteDataSource.deleteUser();
  }
}