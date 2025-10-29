
import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/data/models/user_model.dart';


import '../repositories/google_auth_repository.dart';

class GoogleSignUpUseCase {
  final GoogleAuthRepository repository;
  GoogleSignUpUseCase(this.repository);
  Future<UserResponse> call(String cuil)async{
    return await repository.signUp(cuil);
  }
}
