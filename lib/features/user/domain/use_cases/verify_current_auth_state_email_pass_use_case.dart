

import 'package:nubepagos/core/responses/user_response.dart';

import '../repositories/auth_repository.dart';

class VerifyCurrentAuthStateEmailPassUseCase {
   final AuthRepository repository;
   VerifyCurrentAuthStateEmailPassUseCase(this.repository);
   Stream<UserResponse> call(){
    return repository.authStateChanges();
   }
}