import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nubepagos/app_pages.dart';
import 'package:nubepagos/app_routes.dart';
import 'package:nubepagos/core/utils/firebaseMessaging/firebase_api.dart';
import 'package:nubepagos/features/account/data/data_sources/account_data_source.dart';
import 'package:nubepagos/features/account/data/repositories/account_repository_impl.dart';
import 'package:nubepagos/features/account/domain/use_cases/fetch_accounts_use_case.dart';
import 'package:nubepagos/features/account/presentation/state_managers/account_state_manager.dart';
import 'package:nubepagos/features/card/data/data_sources/card_data_source.dart';
import 'package:nubepagos/features/card/data/repositories/card_repository_impl.dart';
import 'package:nubepagos/features/card/domain/use_cases/get_card_use_case.dart';
import 'package:nubepagos/features/card/presentation/state_managers/card_state_manager.dart';
import 'package:nubepagos/features/contacts/data/data_sources/contact_data_source.dart';
import 'package:nubepagos/features/contacts/data/repositories/contact_repository_impl.dart';
import 'package:nubepagos/features/contacts/domain/use_cases/fetch_contacts_use_case.dart';
import 'package:nubepagos/features/contacts/domain/use_cases/save_contact_use_case.dart';
import 'package:nubepagos/features/contacts/presentation/state_managers/save_contact_state_manager.dart';
import 'package:nubepagos/features/notifications/data/data_sources/fcm_remote_data_source.dart';
import 'package:nubepagos/features/notifications/data/repositories/push_message_repository_impl.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/get_fcm_token.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/request_permission.dart';
import 'package:nubepagos/features/notifications/domain/use_cases/save_fcm_token.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/get_fcm_token/get_fcm_token.dart';
import 'package:nubepagos/features/notifications/presentation/state_managers/message_notification/message_notification.dart';
import 'package:nubepagos/features/transaction/data/data_sources/transaction_data_source.dart';
import 'package:nubepagos/features/transaction/data/repositories/transaction_repository_impl.dart';
import 'package:nubepagos/features/transaction/domain/repositories/transaction_repository.dart';
import 'package:nubepagos/features/transaction/domain/use_cases/fetch_all_transactions_use_case.dart';
import 'package:nubepagos/features/transaction/presentation/state_managers/transaction_state_manager.dart';
import 'package:nubepagos/features/user/data/data_sources/auth_data_source.dart';
import 'package:nubepagos/features/user/data/repositories/auth_repository_impl.dart';
import 'package:nubepagos/features/user/domain/use_cases/google_sign_out_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/google_sign_up_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/google_verify_current_auth_state_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/sign_out_with_email_and_pass_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/signin_with_email_and_pass_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/signup_with_email_and_pass_use_case.dart';
import 'package:nubepagos/features/user/domain/use_cases/verify_current_auth_state_email_pass_use_case.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_in/sign_in_state_manager.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state.dart';
import 'package:nubepagos/features/user/presenation/state_managers/sign_up_with_google/sign_up_with_google_state_manager.dart';
import 'package:nubepagos/widgets/state_manager/bottom_navigation_bar_state_manager.dart';
import './features/user/data/data_sources/google_auth_data_source.dart';
import './features/user/data/repositories/google_auth_repository_impl.dart';
import './features/user/domain/use_cases/google_auth_use_case.dart';
import 'features/contacts/presentation/state_managers/fetch_contacts_state_manager.dart';
import 'features/notifications/data/data_sources/notifications_remote_data_source.dart';
import 'features/notifications/data/repositories/notification_repository_impl.dart';
import 'features/notifications/domain/use_cases/fetch_all_notifications_use_case.dart';
import 'features/notifications/domain/use_cases/mark_last_seen_use_case.dart';
import 'features/notifications/presentation/state_managers/notifications/notifications_state_manager.dart';
import 'features/transaction/data/data_sources/fetch_account_data_source.dart';
import 'features/transaction/data/data_sources/transfer_data_source.dart';
import 'features/transaction/data/repositories/fetch_account_repository_impl.dart';
import 'features/transaction/data/repositories/transfer_repository_impl.dart';
import 'features/transaction/domain/use_cases/fetch_account_by_identifier_use_case.dart';
import 'features/transaction/domain/use_cases/transfer_money_use_case.dart';
import 'features/transaction/presentation/state_managers/fetch_account_state_manager.dart';
import 'features/transaction/presentation/state_managers/tansfer_state_manager/transfer_state_manager.dart';
import 'features/user/data/data_sources/delete_account_data_source.dart';
import 'features/user/data/repositories/delete_account_repository.dart';
import 'features/user/domain/use_cases/delete_account_use_case.dart';
import 'features/user/presenation/state_managers/delete_account/delete_account_state_manager.dart';
import 'features/user/presenation/state_managers/sign_up/sign_up_state_manager.dart';
import 'pages/main_page/main_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("Handling a background message: ${message.messageId}");
}


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  FireBaseApi().initNotifications();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nubepagos',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigoAccent),
        useMaterial3: true
      ),
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
         inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color.fromARGB(255, 37, 38, 56)
         ),
         scaffoldBackgroundColor: Colors.black,
         appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
     
         ),
        
         cardColor: const Color.fromARGB(255, 37, 38, 56),
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(  primary: Colors.indigoAccent,
           primaryContainer: Colors.black,
          secondary: Colors.white,
          tertiary: Colors.white,
          surface: const Color.fromARGB(255, 37, 38, 56),
          seedColor: const Color.fromARGB(255, 37, 38, 56),brightness: Brightness.dark),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.indigoAccent),
              foregroundColor: WidgetStatePropertyAll(Colors.indigoAccent),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7)
              ))

            )
          )
      ),
      onInit: (){
        final SignUpStateManager signUpStateManager = Get.put(SignUpStateManager(SignUpWithEmailAndPassUseCase(AuthRepositoryImpl(AuthDataSourceImpl()))));
        final SignUpWithGoogleStateManager signUpWithGoogleStateManager = Get.put(SignUpWithGoogleStateManager(GoogleSignUpUseCase(GoogleAuthRepositoryImpl(GoogleAuthDataSourceImpl()))));
        final SignInStateManager signInStateManager = Get.put(SignInStateManager(SignInWithEmailAndPasswordUseCase(AuthRepositoryImpl(AuthDataSourceImpl())),
        VerifyCurrentAuthStateEmailPassUseCase(AuthRepositoryImpl(AuthDataSourceImpl())),
        SignOutWithEmailAndPassUseCase(AuthRepositoryImpl(AuthDataSourceImpl())),
        GoogleSignOutUseCase(GoogleAuthRepositoryImpl(GoogleAuthDataSourceImpl())),
        GoogleVerifyCurrentAuthStateUseCase(GoogleAuthRepositoryImpl(GoogleAuthDataSourceImpl())),
        GoogleAuthUseCase(GoogleAuthRepositoryImpl(GoogleAuthDataSourceImpl()))
        ));
        final AccountStateManager accountStateManager = Get.put(AccountStateManager(FetchAccountsUseCase(AccountRepositoryImpl(AccountDataSourceImpl()))));
        final SaveContactStateManager saveContactStateManager = Get.put(SaveContactStateManager(SaveContactUseCase(ContactRepositoryImpl(ContactDataSourceImpl()))));
        final FetchContactsStateManager fetchContactsStateManager = Get.put(FetchContactsStateManager(FetchContactsUseCase(ContactRepositoryImpl(ContactDataSourceImpl()))));
        final FetchAccountStateManager fetchAccountStateManager = Get.put(FetchAccountStateManager(FetchAccountByIdentifierUseCase(FetchAccountRepositoryImpl(FetchAccountDataSourceImpl()))));
        final TransactionStateManager transactionStateManager = Get.put(TransactionStateManager(FetchAllTransactionsUseCase(TransactionRepositoryImpl(TransactionDataSourceImpl()))));
        final CardStateManager cardStateManager = Get.put(CardStateManager(GetCardUseCase(CardRepositoryImpl(CardDataSourceImpl()))));
        TransferStateManager transferStateManager = Get.put(TransferStateManager(TransferMoneyUseCase(TransferRepositoryImpl(TransferDataSourceImpl()))));
        final GetFcmTokenStateManager getFcmTokenStateManager = Get.put(GetFcmTokenStateManager(GetFcmTokenUseCase(PushRepositoryImpl(FcmRemoteDataSource())),SaveFcmTokenUseCase(PushRepositoryImpl(FcmRemoteDataSource()))));
        final NavigationBarStateManager navigationBarStateManager = Get.put(NavigationBarStateManager());
        final DeleteAccountStateManager deleteAccountStateManager = Get.put(
        DeleteAccountStateManager(DeleteAccountUseCase(DeleteAccountRepositoryImpl(DeleteAccountDataSourceImpl())))
    );
      },
      getPages: AppPages.routes,
      initialRoute: Routes.MAIN,
      debugShowCheckedModeBanner: false,
    );
  }
}



