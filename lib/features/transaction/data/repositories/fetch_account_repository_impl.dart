

import 'package:nubepagos/core/responses/account_user_response.dart';
import 'package:nubepagos/features/transaction/data/data_sources/fetch_account_data_source.dart';
import 'package:nubepagos/features/transaction/domain/repositories/fetch_account_repository.dart';

class FetchAccountRepositoryImpl implements FetchAccountRepository {
   FetchAccountDataSource dataSource;
   FetchAccountRepositoryImpl(this.dataSource);
   @override
  Future<AccountUserResponse> fetchByIdentifier(String identifier, String token)async {
    return await dataSource.fetchByIdentifier(identifier, token);
  }
}