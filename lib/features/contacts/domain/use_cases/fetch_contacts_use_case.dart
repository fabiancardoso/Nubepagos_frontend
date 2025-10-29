


import 'package:nubepagos/core/responses/contact_response.dart';
import '../repositories/contact_repository.dart';

class FetchContactsUseCase {
  ContactRepository repository;
  FetchContactsUseCase(this.repository);

  Future<ContactResponse> call(String token)async{
    return await repository.fetchAll(token);
  }
}