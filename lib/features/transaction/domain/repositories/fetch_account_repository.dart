

import 'package:nubepagos/core/responses/account_user_response.dart';

abstract class FetchAccountRepository {
  Future<AccountUserResponse> fetchByIdentifier(String identifier,String token);
}