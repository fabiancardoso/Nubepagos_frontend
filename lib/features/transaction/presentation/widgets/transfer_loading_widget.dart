
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

class TransferLaodingWidget extends StatefulWidget {
  const TransferLaodingWidget({super.key});

  @override
  State<TransferLaodingWidget> createState() => _TransferLaodingWidgetState();
}

class _TransferLaodingWidgetState extends State<TransferLaodingWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 90,
            height: 30,
            child: LoadingIndicator(indicatorType: Indicator.ballPulse,
             colors: [Colors.indigoAccent,],
             strokeWidth: 2,
            ),
          ),
          Text("Estamos procesando la transferencia",
           style: GoogleFonts.montserrat(
            color: Colors.white
           ),
          )
        ],
      ),
    );
  }
}