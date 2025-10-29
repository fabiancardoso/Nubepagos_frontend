
import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/data/models/user_model.dart';

import '../repositories/auth_repository.dart';

class SignUpWithEmailAndPassUseCase {
  final AuthRepository repository;
  SignUpWithEmailAndPassUseCase(this.repository);
  Future<UserResponse> call(UserModel user)async{
    return await repository.signUp(user);
  }
}