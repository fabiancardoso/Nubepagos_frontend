import 'package:get/get.dart';
import 'package:nubepagos/auth_middleware.dart';
import 'package:nubepagos/pages/home/home.dart';
import 'package:nubepagos/pages/main_page/main_page.dart';
import 'package:nubepagos/pages/notifications/notifications_page.dart';
import 'package:nubepagos/pages/payment_cards_page/payment_card_page.dart';
import 'package:nubepagos/pages/profile/profile.dart';
import 'package:nubepagos/pages/sign_up_with_google/sign_up_with_google.dart';
import 'package:nubepagos/pages/transfer/transfer_page.dart';
import 'pages/sign_in/sign_in.dart';
import 'app_routes.dart';
import 'pages/sign_up/sign_up.dart';
import 'pages/sign_up_with_email/sign_up_with_email.dart';
import 'pages/transfer_to_new_account/transfer_to_new_account.dart';

class AppPages{
  static final routes = [
    GetPage(name: Routes.MAIN, page: ()=>MainPage(),),
    GetPage(name: Routes.SIGNIN, page: ()=>SignInPage()),
    GetPage(name: Routes.SIGNUP, page: ()=>SignUpPage()),
    GetPage(name: Routes.SIGNUPWITHEMAIL, page: ()=>SignUpWithEmailPage()),
    GetPage(name: Routes.SIGNUPWITHGOOGLE, page: ()=>SignUpWithGooglePage()),
    GetPage(name: Routes.HOME, page: ()=>HomePage(),middlewares: [AuthMiddleware()]),
    GetPage(name: Routes.TRANSFER, page: ()=>TransferPage(),middlewares: [AuthMiddleware()]),
    GetPage(name: Routes.TRANSFERTONEWACCOUNT, page: ()=>TransferToNewAccountPage(),middlewares: [AuthMiddleware()]),
    GetPage(name: Routes.PAYMENTCARDS, page: ()=>PaymentCardsPage(),middlewares: [AuthMiddleware()]),
    GetPage(name: Routes.PROFILE, page: ()=>ProfilePage(),/*middlewares: [AuthMiddleware()]*/),
    GetPage(name: Routes.NOTIFICATIONS, page: ()=>NotificationsPage(),middlewares: [AuthMiddleware()]),
  ];
}