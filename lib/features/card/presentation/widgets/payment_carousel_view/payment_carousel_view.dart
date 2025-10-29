import 'package:flutter/material.dart';
import 'package:nubepagos/features/card/data/models/Card_model.dart';
import 'package:nubepagos/features/card/presentation/widgets/payment_card_view/payment_card_view.dart';

class PaymentCarouselView extends StatefulWidget {
  const PaymentCarouselView({super.key,
   required this.paymentCards
  });
  final List<PaymentCardModel> paymentCards;
  @override
  State<PaymentCarouselView> createState() => _PaymentCarouselViewState();
}

class _PaymentCarouselViewState extends State<PaymentCarouselView> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 600,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.paymentCards.length,
            onPageChanged: (index){
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context,index){
              final card = widget.paymentCards[index];
              return AnimatedBuilder(animation: _pageController, builder: (context,child){
                double scale = 1.0;
                if(_pageController.position.haveDimensions){
                  scale = (_pageController.page! - index).abs();
                  scale = (1-(scale*0.2)).clamp(0.8, 1.0);

                }
                return Transform.scale(
                  scale: scale,
                  child: PaymentCardView(paymentCard: card),
                );
              });
            }),
        )
      ],
    );
  }
}