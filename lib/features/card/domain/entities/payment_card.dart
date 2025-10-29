

class PaymentCard {
   final int id;
  String	num;       
  String	namePrinted;    
  String	cvv;            
  String	issueDate;      
 final String	publicationDate; 
 final int	isVirtual;           
 final String	cardType;        
 final String	cardState;   

 PaymentCard({required this.id,required this.num,required this.namePrinted, required this.cvv,
  required this.issueDate,
  required this.publicationDate,
  required this.isVirtual,
  required this.cardType,
  required this.cardState  
 }); 
}