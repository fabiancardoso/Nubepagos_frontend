

import '../../../../core/responses/user_response.dart';
import '../repositories/google_auth_repository.dart';

class GoogleAuthUseCase {
  final GoogleAuthRepository repository;
  GoogleAuthUseCase(this.repository);

  Future<UserResponse> call()async{
    return await repository.authenticate();
  }
}