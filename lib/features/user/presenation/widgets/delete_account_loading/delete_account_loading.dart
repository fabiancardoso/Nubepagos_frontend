import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

class DeleteAccountLoading extends StatefulWidget {
  const DeleteAccountLoading({super.key});

  @override
  State<DeleteAccountLoading> createState() => _DeleteAccountLoadingState();
}

class _DeleteAccountLoadingState extends State<DeleteAccountLoading> {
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
           Text("Estamos eliminando su cuenta. Este proceso tomará varios segundos.")
          ],
        ),
      );
  }
}