
abstract class TransferRepository {
  Future<int> sendMoney(int originAccountID ,int recipientAccountID,double amount,String token);
}

