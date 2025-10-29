import 'package:nubepagos/core/responses/transaction_response.dart';
import 'package:nubepagos/features/transaction/domain/repositories/transaction_repository.dart';

class FetchAllTransactionsUseCase {
  TransactionRepository repository;
  FetchAllTransactionsUseCase(this.repository);

  Future<TransactionResponse> call(String token)async{
    TransactionResponse response = await repository.fetchAll(token);
    if(response.failure == null && response.transactions != null){
      response.transactions!.sort((a,b)=>b.date.compareTo(a.date));
    }
    return response;
  }
}