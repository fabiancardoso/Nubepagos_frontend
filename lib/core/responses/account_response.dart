
import 'package:nubepagos/core/responses/response.dart';

import '../../features/account/data/models/account_model.dart';

class AccountResponse extends Response{
  List<AccountModel>? accounts;
  AccountResponse({this.accounts,super.failure ,required super.responseCode});
}