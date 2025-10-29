

import '../../features/transaction/data/models/account_user_model.dart';
import 'response.dart';

class AccountUserResponse extends Response{
  AccountUserModel? accountUser;
  AccountUserResponse({this.accountUser,super.failure ,required super.responseCode});
}