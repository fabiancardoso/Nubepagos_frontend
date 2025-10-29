

import 'package:nubepagos/core/responses/response.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/contacts/domain/entities/contact.dart';

class SaveContactResponse extends Response{
  AccountBase? account;
  SaveContactResponse({required super.responseCode,this.account,super.failure});
}

class ContactResponse extends Response{
  List<Contact>? contacts;
  ContactResponse({required super.responseCode,this.contacts,super.failure});
}