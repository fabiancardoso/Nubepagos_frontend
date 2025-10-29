

import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nubepagos/core/utils/encrypter.dart';

import '../../domain/entities/payment_card.dart';



class PaymentCardModel extends PaymentCard{
  bool visibleCardData = false;
  bool visibleCvv = false;
  PaymentCardModel({required super.id,required super.num,
  required super.cvv, 
  required super.namePrinted,
  required super.cardState,
   required super.cardType,
   required super.isVirtual,
   required super.issueDate,
   required super.publicationDate
  });

  factory PaymentCardModel.fromJson(json){
    var cardType = json["CardType"];
    var cardState = json["CardState"];
    print("Card: ${json}");
    return PaymentCardModel(
      id: int.parse(json["ID"].toString()),
      num: json["Num".toString()],
      cvv: json["Cvv"].toString(),
      namePrinted: json["NamePrinted"].toString(),
      cardState: cardState["Name"],
      cardType: cardType["Name"],
      isVirtual: json["IsVirtual"].toString()=="true"? 1 : 0,
      issueDate: json["IssueDate"].toString(),
      publicationDate: json["PublicationDate"].toString()
    );
  }
  toggleVisibleCardData(){
    visibleCardData = !visibleCardData;
    if(visibleCardData){
      if(visibleCvv){
        toggleVisibleCvv();
      }
      return decryptCardData(); 
    }
    encryptCardData();
  }
  
  toggleVisibleCvv(){
    visibleCvv = !visibleCvv;
    if(visibleCvv){
      if(visibleCardData){
        toggleVisibleCardData();
      }
      return decryptCvv();
    }
    encryptCvv();
  }

  decryptCardData()async{
    final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
    this.num = await Encrypter.AESDecrypt(this.num, secretKey);
    issueDate = await Encrypter.AESDecrypt(issueDate, secretKey);
    namePrinted = await Encrypter.AESDecrypt(namePrinted, secretKey);
  }
  decryptCvv()async{
    final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
    cvv = await Encrypter.AESDecrypt(cvv, secretKey);
  }
  encryptCardData()async{
    final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
    this.num = await Encrypter.AESEncrypt(this.num, secretKey);
    issueDate = await Encrypter.AESEncrypt(issueDate, secretKey);
    namePrinted = await Encrypter.AESEncrypt(namePrinted, secretKey);
  }
  encryptCvv()async{
    final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
    cvv = await Encrypter.AESEncrypt(cvv, secretKey);
  }
  
}