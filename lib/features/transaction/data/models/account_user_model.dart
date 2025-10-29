

import 'package:nubepagos/features/transaction/domain/entities/account_user.dart';

class AccountUserModel extends AccountUser{
  AccountUserModel({required super.accountID,
  required super.name,
  required super.lastname,
  required super.email,
  required super.cuil,
  required super.alias,
  required super.cvu
  });

  factory AccountUserModel.fromJson(json){
    return AccountUserModel(accountID: int.parse(json["AccountID"].toString()), name: json["Name"], lastname: json["Lastname"], email: json["Email"], cuil: json["Cuil"], alias: json["Alias"], cvu: json["Cvu"]);
  }
}