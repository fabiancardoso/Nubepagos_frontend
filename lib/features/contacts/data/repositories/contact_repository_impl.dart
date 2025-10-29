
import 'package:nubepagos/core/responses/contact_response.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/contacts/data/data_sources/contact_data_source.dart';
import 'package:nubepagos/features/contacts/domain/repositories/contact_repository.dart';

class ContactRepositoryImpl implements ContactRepository{
  ContactDataSource dataSource;
  ContactRepositoryImpl(this.dataSource);

  @override
  Future<SaveContactResponse> save(AccountBase account, String token) async{
    return await dataSource.save(account, token);   
  }
  @override
  Future<ContactResponse> fetchAll(String token) async{
    return await dataSource.fetchAll(token);
  }
}