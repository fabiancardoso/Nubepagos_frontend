

import 'package:nubepagos/core/responses/transaction_response.dart';
import 'package:nubepagos/features/transaction/data/data_sources/transaction_data_source.dart';
import 'package:nubepagos/features/transaction/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository{
  TransactionDataSource dataSource;
  TransactionRepositoryImpl(this.dataSource);
  @override
  Future<TransactionResponse> fetchAll(String token)async {
    return await dataSource.fetchAll(token);
  }
}