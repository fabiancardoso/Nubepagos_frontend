import 'package:flutter/material.dart';

class TransferErrorWidget extends StatefulWidget {
  const TransferErrorWidget({super.key});

  @override
  State<TransferErrorWidget> createState() => _TransferErrorWidgetState();
}

class _TransferErrorWidgetState extends State<TransferErrorWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("No hemos podido procesar la transferencia. \n Intente mas tarde!"),
    );
  }
}