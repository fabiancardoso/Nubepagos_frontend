
import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nubepagos/core/remote_server/base_url/base_url.dart';

import '../../../../core/utils/encrypter.dart';



abstract class TransferDataSource {
  Future<int> sendMoney(int originAccountID ,int recipientAccountID,double amount,String token);
}


class TransferDataSourceImpl implements TransferDataSource{
  @override
  Future<int> sendMoney(int originAccountID ,int recipientAccountID,double amount, String token) async{
    final String secretKey = dotenv.env['ENCRYPTION_KEY'].toString(); 
    try{
      BaseUrl baseUrl = BaseUrl();
      String data = Encrypter.AESEncrypt(jsonEncode({
         "OriginAccountID": originAccountID,
         "RecipientAccountID": recipientAccountID,
         "Amount": amount
       }),secretKey);
      baseUrl.addToHeader("Authorization", "Bearer $token");
      var response = await baseUrl.post("/api/transaction/",
       jsonEncode({
         "data": data
       })
      
      );
       return response.statusCode;
    }catch(e){
      return 0;
    }
  }
}