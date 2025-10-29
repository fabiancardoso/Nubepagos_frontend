import 'package:nubepagos/core/responses/contact_response.dart';
import '../../../account/domain/entities/account.dart';

abstract class ContactRepository {
  Future<SaveContactResponse> save(AccountBase account,String token);
  Future<ContactResponse> fetchAll(String token);

}