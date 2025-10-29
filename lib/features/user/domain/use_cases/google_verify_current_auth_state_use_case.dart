

import '../../../../core/responses/user_response.dart';
import '../repositories/google_auth_repository.dart';

class GoogleVerifyCurrentAuthStateUseCase {
   final GoogleAuthRepository repository;
   GoogleVerifyCurrentAuthStateUseCase(this.repository);
   Stream<UserResponse> call(){
    return repository.authStateChanges();
   }
}