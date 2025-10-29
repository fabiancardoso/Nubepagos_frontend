


import 'package:nubepagos/core/responses/account_user_response.dart';
import 'package:nubepagos/features/transaction/domain/repositories/fetch_account_repository.dart';

class FetchAccountByIdentifierUseCase {
  FetchAccountRepository repository;
  FetchAccountByIdentifierUseCase(this.repository);
  
  Future<AccountUserResponse> call(String identifier,String token)async{
    return await repository.fetchByIdentifier(identifier, token);
  }

}