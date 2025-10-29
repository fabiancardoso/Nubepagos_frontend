

import 'package:nubepagos/features/account/domain/entities/account.dart';

class AccountModel extends Account {
  AccountModel({
    required int id,
    required String alias,
    required String cvu,
    required double balance,
    required String openingDate,
  }):super(id: id,alias: alias,cvu: cvu,balance: balance,openingDate: openingDate);

   factory AccountModel.fromJson(json){
    return AccountModel(id: int.parse(json["ID"].toString()), alias: json["Alias"].toString(), cvu: json["Cvu"].toString(), balance: double.parse(json["Balance"].toString()), openingDate: json["OpeningDate"].toString());
  }
}