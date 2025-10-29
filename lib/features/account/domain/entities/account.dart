
class AccountBase {
  final int id;       
	final String cvu;        
	final String alias;      
	AccountBase({required this.id,required this.cvu,required this.alias});            
 
}


class Account extends AccountBase{      
	final double balance;     
	final String openingDate;
	Account({required super.id,required super.cvu,required super.alias, required this.balance,required this.openingDate});            
 
}