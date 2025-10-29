

import 'package:nubepagos/core/responses/account_response.dart';


abstract class AccountRepository{

  Future<AccountResponse> fetch(String token);
}