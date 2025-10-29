
import 'dart:convert';

import 'package:nubepagos/core/error/failures.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';
import 'package:nubepagos/core/responses/contact_response.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';
import 'package:nubepagos/features/contacts/data/models/Contact_model.dart';

abstract class ContactDataSource {
  Future<SaveContactResponse> save(AccountBase account,String token);
  Future<ContactResponse> fetchAll(String token);
}

class ContactDataSourceImpl implements ContactDataSource{

  @override
  Future<SaveContactResponse> save(AccountBase account,String token) async{
    try{
      BaseUrl baseUrl = BaseUrl();
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await baseUrl.post("/api/account/contacts/save", jsonEncode({
        "RecipientAccountID": account.id
      }));

      if(response.statusCode == 201){
        return SaveContactResponse(responseCode: 201,account: account);
      } 
      return SaveContactResponse(responseCode: response.statusCode,failure: ServerFailure("${response.reasonPhrase}"));
    }catch(e){
        return SaveContactResponse(responseCode: 0,failure: ServerFailure("Upps! ha ocurrido un error inesperado: \n $e"));
    }
  }

  @override
  Future<ContactResponse> fetchAll(String token) async{
    try{
     BaseUrl baseUrl = BaseUrl();
     baseUrl.addToHeader("Authorization", "Bearer $token");
     var response = await baseUrl.get("/api/account/contacts");
     if(response.statusCode == 200){
      var body = utf8.decode(response.bodyBytes);
      var json = jsonDecode(body);
      if(json == null){
        return ContactResponse(responseCode: 200,contacts: []);
      }
      return ContactResponse(responseCode: 200,contacts: convertJsonToContactList(json));
     }
     return ContactResponse(responseCode: response.statusCode,failure: ServerFailure("Error: ${response.reasonPhrase}"));
    }catch(e){
      return ContactResponse(responseCode: 0,failure: ServerFailure("Error: $e"));
    }
  }

  List<ContactModel> convertJsonToContactList(json){
    List<ContactModel> contacts = []; 
    for(json in json){
      contacts.add(ContactModel.fromJson(json));
    }
    return contacts;
  }
}