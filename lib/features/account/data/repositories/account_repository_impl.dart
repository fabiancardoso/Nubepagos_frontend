

import 'package:nubepagos/core/responses/account_response.dart';

import '../../domain/repositories/account_repository.dart';
import '../data_sources/account_data_source.dart';

class AccountRepositoryImpl implements AccountRepository{
  final AccountDataSource remoteDataSource;
  AccountRepositoryImpl(this.remoteDataSource);

  @override
  Future<AccountResponse> fetch(String token)async {
    return await remoteDataSource.fetch(token);
  }
}