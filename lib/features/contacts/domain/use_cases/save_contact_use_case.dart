
import 'package:nubepagos/core/responses/contact_response.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/contacts/domain/repositories/contact_repository.dart';

class SaveContactUseCase {
  ContactRepository repository;
  SaveContactUseCase(this.repository);

  Future<SaveContactResponse> call(AccountBase account,String token)async{
    return await repository.save(account, token);
  }
}