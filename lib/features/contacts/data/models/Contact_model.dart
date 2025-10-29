

import '../../domain/entities/contact.dart';

class ContactModel extends Contact{
  ContactModel({required super.id,required super.name,required super.photoURl,required super.lastname, required super.userID,required super.cvu,required super.alias});

  factory ContactModel.fromJson(json){
    json = json["Recipient"];
    return ContactModel(id: int.parse(json["ID"].toString()), name: json["Name"],photoURl: json["PhotoUrl"].toString() ,lastname: json["Lastname"], userID: int.parse(json["UserID"].toString()), cvu: json["Cvu"], alias: json["Alias"]);
  }
}