

import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/domain/repositories/auth_repository.dart';

class SignInWithEmailAndPasswordUseCase {
  final AuthRepository repository;
  SignInWithEmailAndPasswordUseCase (this.repository);
  Future<UserResponse> call(String email,String password)async{
    return await repository.signIn(email, password);
  }
}