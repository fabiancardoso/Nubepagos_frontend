


import 'package:nubepagos/features/user/domain/repositories/delete_account_repository.dart';

class DeleteAccountUseCase {
  DeleteAccountRepository repository;
  DeleteAccountUseCase(this.repository);

  Future<int> call(String token)async{
    return await repository.delete(token);
  }
}