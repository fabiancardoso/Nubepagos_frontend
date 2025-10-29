import 'package:flutter/material.dart';

class CompletedTransferWidget extends StatefulWidget {
  CompletedTransferWidget({super.key,this.child});
  Widget? child;
  @override
  State<CompletedTransferWidget> createState() => _CompletedTransferWidgetState();
}

class _CompletedTransferWidgetState extends State<CompletedTransferWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          Text("La transferencia se ha completado."),
          if(widget.child != null) widget.child!
        ],
      ),
    );
  }
}