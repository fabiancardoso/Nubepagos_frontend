

import 'package:nubepagos/features/transaction/domain/repositories/transfer_repository.dart';

class TransferMoneyUseCase {
  TransferRepository repository;
  TransferMoneyUseCase(this.repository);
  Future<int> call(int originAccountID ,int recipientAccountID,double amount,String token)async{
   return await repository.sendMoney(originAccountID,recipientAccountID ,amount, token);
  }
}