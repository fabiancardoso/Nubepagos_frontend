
import 'package:nubepagos/core/responses/user_response.dart';
import 'package:nubepagos/features/user/data/models/user_model.dart';

import '../repositories/auth_repository.dart';

class SignOutWithEmailAndPassUseCase {
  final AuthRepository repository;
  SignOutWithEmailAndPassUseCase(this.repository);
  Future<bool> call()async{
    return await repository.signOut();
  }
}