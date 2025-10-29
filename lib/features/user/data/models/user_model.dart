import 'package:nubepagos/features/user/domain/entities/user.dart';

class UserModel extends User{
  UserModel({
    required super.id,
    required String email,
    required String name,
    required String lastname,
    required String photoUrl,
    required String idToken,
    required String cuil,
    required String phone,
    String password = "",
  }): super(email: email,name: name,lastname: lastname,photoUrl: photoUrl,idToken: idToken,cuil: cuil,phone: phone,password: password);

  factory UserModel.fromJson(json,String idToken){
    
    return UserModel(id: int.parse(json["ID"].toString()),email: json["Email"].toString(), name: json["Name"].toString(), lastname: json["Lastname"].toString(), photoUrl: json["PhotoUrl"].toString(), idToken: idToken.toString(), cuil: json["Cuil"].toString(), phone: json["Phone"].toString());
  }
}