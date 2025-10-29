

import 'package:nubepagos/core/responses/response.dart';
import 'package:nubepagos/features/transaction/domain/entities/transaction.dart';

class TransactionResponse extends Response{
  List<Transaction>? transactions;
  TransactionResponse({this.transactions,required super.responseCode,super.failure});
}