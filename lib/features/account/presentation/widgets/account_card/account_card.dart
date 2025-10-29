import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubepagos/features/account/domain/entities/account.dart';

class AccountCard extends StatefulWidget {
  const AccountCard({super.key,required this.width,required this.account, required this.onPressTransfer, required this.onPressAliasAndCvu});
  final Account account;
  final void Function() onPressTransfer;
  final void Function() onPressAliasAndCvu;
  final double width;
  @override
  State<AccountCard> createState() => _AccountCardState();
}

class _AccountCardState extends State<AccountCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: 200,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                Row(

                  spacing: 20,
                  children: [
                    SizedBox(),
                    Text("Cuenta en pesos"),
                  ],
                ),
                Row(
                  spacing: 20,
                  children: [
                    SizedBox(),
                  Text("\$${widget.account.balance.toString()}",
                   style: GoogleFonts.montserrat(
                    fontSize: 28,
                    fontWeight: FontWeight.w800
                   ),
                  )
                ],),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Column(
                  children: [
                    IconButton(onPressed: (){widget.onPressTransfer();}, icon: Icon(Icons.swap_horiz,
                     color: Colors.indigoAccent,
                    )),
                    Text("Transferir")
                  ],
                ),
                Column(
                  children: [
                    IconButton(onPressed: (){widget.onPressAliasAndCvu();}, icon: Icon(Icons.credit_card,
                     color: Colors.indigoAccent,
                    )),
                    Text("Alias y cvu")
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}