import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/states/states.dart';
import '../../../features/card/presentation/state_managers/card_state_manager.dart';
import '../../../features/card/presentation/widgets/payment_carousel_view/payment_carousel_view.dart';

class BodyPaymentCardsView extends StatefulWidget {
  const BodyPaymentCardsView({super.key,
   required this.leftPadding,
   required this.rightPadding
  });
  final double leftPadding;
  final double rightPadding;
  @override
  State<BodyPaymentCardsView> createState() => _BodyPaymentCardsViewState();
}

class _BodyPaymentCardsViewState extends State<BodyPaymentCardsView> {
  @override
  Widget build(BuildContext context) {
     final CardStateManager cardStateManager = Get.find();
    return GetBuilder<CardStateManager>(
        init: cardStateManager,
        builder: (_) {
          if(cardStateManager.state is LoadingState){
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return ListView(
            children: [
              Padding(
                padding: EdgeInsets.only(left: widget.leftPadding,right: widget.rightPadding),
                child: Column(children: [
                  PaymentCarouselView(paymentCards: cardStateManager.cards!)
                ],),
              )
            ],
          );
        }
      );
  }
}