

import 'package:nubepagos/features/transaction/data/data_sources/transfer_data_source.dart';
import 'package:nubepagos/features/transaction/domain/repositories/transfer_repository.dart';

class TransferRepositoryImpl implements TransferRepository{
  TransferDataSource dataSource;
  TransferRepositoryImpl(this.dataSource);
  @override
  Future<int> sendMoney(int originAccountID ,int recipientAccountID, double amount, String token) async{
    return await dataSource.sendMoney(originAccountID,recipientAccountID, amount, token);
  }
}