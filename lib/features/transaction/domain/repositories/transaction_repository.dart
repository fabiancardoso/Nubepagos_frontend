

import 'package:nubepagos/core/responses/transaction_response.dart';

abstract class TransactionRepository {
  Future<TransactionResponse> fetchAll(String token);
}

