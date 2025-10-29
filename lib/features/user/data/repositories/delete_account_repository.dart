

import 'package:nubepagos/features/user/data/data_sources/delete_account_data_source.dart';
import 'package:nubepagos/features/user/domain/repositories/delete_account_repository.dart';

class DeleteAccountRepositoryImpl implements DeleteAccountRepository {
  final DeleteAccountDataSource dataSource;
  DeleteAccountRepositoryImpl(this.dataSource);

  @override
  Future<int> delete(String token) {
    return dataSource.delete(token);
  }
}