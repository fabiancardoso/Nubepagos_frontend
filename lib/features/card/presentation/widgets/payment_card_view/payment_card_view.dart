import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/Card_model.dart';

class PaymentCardView extends StatefulWidget {
  const PaymentCardView({super.key,
  //  required this.onToggleCardData,
  //  required this.onToggleCvv
  required this.paymentCard,
  });
  final PaymentCardModel paymentCard;
  // final void Function() onToggleCardData;
  // final void Function() onToggleCvv;
  @override
  State<PaymentCardView> createState() => _PaymentCardViewState();
}

class _PaymentCardViewState extends State<PaymentCardView> {
  @override
  Widget build(BuildContext context) {
    return  Column(
      spacing: 40,
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            
            gradient: LinearGradient(colors: [
              Colors.black,
              const Color.fromARGB(127, 83, 109, 254),
              const Color.fromARGB(127, 83, 109, 254),
              const Color.fromARGB(127, 124, 77, 255),
              const Color.fromARGB(127, 124, 77, 255),
              Colors.black
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
              color: const Color.fromARGB(255, 24, 24, 24),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
            ]
          ),
              width: MediaQuery.sizeOf(context).width/1.1618,
              height: 200,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width/1.1618,
                child: Card(
                  elevation: 16,
                  margin: EdgeInsets.zero,
                  shadowColor: Colors.indigoAccent.shade100,
                  
                  color: Colors.transparent,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                          
                          widget.paymentCard.visibleCardData? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 30,
                            children: [
                              Text(widget.paymentCard.num.substring(0,4),
                               style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                               
                              ),
                              Text(widget.paymentCard.num.substring(4,8),
                               style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              Text(widget.paymentCard.num.substring(8,12),
                               style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              Text(widget.paymentCard.num.substring(12,16),
                               style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                            ],
                          ) : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 30,
                            children: [
                              Text("****",
                              style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              Text("****",
                              style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              Text("****",
                              style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              Text("****",
                              style: GoogleFonts.robotoMono(
                                fontSize: 20,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(children: [
                                widget.paymentCard.visibleCardData?  Text(widget.paymentCard.issueDate,
                                  style: GoogleFonts.robotoMono(
                                fontSize: 14,
                               
                               ),
                                ) : Text("*****",
                                  style: GoogleFonts.robotoMono(
                                fontSize: 14,
                               
                               ),
                                ),
                              ],),
                              Row(
                                children: [
                                  IconButton(onPressed: ()async{
                                    setState(() {
                                      widget.paymentCard.toggleVisibleCvv();
                                    });
                                  }, icon: Icon(widget.paymentCard.visibleCvv? Icons.visibility_sharp : Icons.visibility_off_sharp)),
                                  widget.paymentCard.visibleCvv? Text(widget.paymentCard.cvv,
                                   style: GoogleFonts.robotoMono(
                                fontSize: 14,
                               
                               ),
                                  ) : Text("***",
                                    style: GoogleFonts.robotoMono(
                                fontSize: 14,
                               
                               ),
                                  ),
                                ],
                              ),
                              
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            spacing: widget.paymentCard.visibleCardData? 50 : 80,
                            children: [
                              Text(widget.paymentCard.visibleCardData? widget.paymentCard.namePrinted : "***** ******",
                               textAlign: TextAlign.left,
                                style: GoogleFonts.robotoMono(
                                fontSize: 16,
                                fontWeight: FontWeight.w500
                               ),
                              ),
                              // SizedBox(
                                
                              // ),
                              Text("BISA",
                               style: GoogleFonts.montserrat(
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w700,
                                fontSize: 35,
                                color: Color(0xFF1A1F71),
                                letterSpacing: -1.5,
                               ),
                              )
                            ],
                          ),
                        ],),
                      ),
              )),


                Card(
                  child: ListTile(
                    leading: Icon(Icons.visibility_sharp,
                      color: Colors.indigoAccent,
                    ),
                    title: Text("Ver datos"),
                    trailing: IconButton(onPressed: ()async{
                                setState(() {
                                  widget.paymentCard.toggleVisibleCardData();
                                });
                              }, icon: widget.paymentCard.visibleCardData? Icon(Icons.toggle_on,
                               color: Colors.indigoAccent,
                               size: 35,
                              ) : Icon(Icons.toggle_off,size: 35,)),
                  ),
                )    
      ],
    );
  }
}