

import 'package:nubepagos/features/transaction/domain/entities/transaction.dart';
import 'package:nubepagos/features/user/data/models/user_model.dart';

class TransactionModel extends Transaction{
  TransactionModel({required super.id,required super.amount,required super.timeAgo ,required super.date,required super.type ,required super.originUser, required super.recipientUser});

  factory TransactionModel.fromJson(json){
     return TransactionModel(
        id: int.parse(json["ID"].toString()),
        amount: double.parse(json["Amount"].toString()),
        date:  DateTime.parse(json["CreatedAt"]),
        type: json["Type"],
        timeAgo: json["TimeAgo"],
        originUser: UserModel.fromJson(json["OriginUser"], ""),
        recipientUser: UserModel.fromJson(json["RecipientUser"], "")
     );
  }
}