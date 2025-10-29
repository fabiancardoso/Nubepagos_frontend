

import 'package:nubepagos/features/account/domain/entities/account.dart';

class Contact extends AccountBase{
  final String name;
  final String lastname;
  final int userID;
  final String photoURl;
  Contact({required this.name, required this.lastname,required this.userID ,required this.photoURl,required super.id,required super.cvu,required super.alias});
}