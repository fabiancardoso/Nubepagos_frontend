

import 'package:nubepagos/features/account/domain/entities/account.dart';

class TransferValidator {

  static String? validate(Account originAccount,double amount){
      if(amount <= 0){
        return "El monto no puede ser ni 0 ni negativo";
      }
      
      if(amount > originAccount.balance){
        return "El monto supera tu dinero disponible";
      }
      return null;
  }
}