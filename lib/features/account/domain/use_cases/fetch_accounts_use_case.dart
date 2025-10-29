

import 'package:nubepagos/features/account/domain/repositories/account_repository.dart';

import '../../../../core/responses/account_response.dart';


class FetchAccountsUseCase {
  final AccountRepository repository;
  FetchAccountsUseCase(this.repository);
  Future<AccountResponse> call(String token)async{
    return await repository.fetch(token);
  }
}