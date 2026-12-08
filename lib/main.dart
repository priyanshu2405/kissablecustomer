import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable_userapp/app_e_commerce/e_comm_stripe_payment_services.dart';
import 'package:kissable_userapp/constant/key_constants.dart';
import 'package:kissable_userapp/controller/agreement_waiver_view/agreement_waiver_view_controller.dart';
import 'package:kissable_userapp/firebase_options.dart';
import 'package:kissable_userapp/initial_binding.dart';
import 'package:kissable_userapp/packages/resources/src/theme/theme.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/features/splash/splash_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:kissable_userapp/src/logic/language_controller.dart';
import 'package:kissable_userapp/src/logic/main_controller.dart';
import 'package:kissable_userapp/src/utils/stripe_payment_services.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
String currentRoute = "";

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   Stripe.publishableKey = publishKey;
//   await Stripe.instance.applySettings();
//
//   Get.put(LanguageController());
//   SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.white,
//       statusBarBrightness: Brightness.dark,
//       statusBarIconBrightness: Brightness.dark,
//       systemNavigationBarColor: Colors.transparent,
//       systemNavigationBarDividerColor: Colors.transparent,
//       systemNavigationBarIconBrightness: Brightness.dark,
//       systemNavigationBarContrastEnforced: false,
//       systemStatusBarContrastEnforced: false,
//     ),
//   );
//   Get.lazyPut(() => MainController());
//
//   runApp(MyApp());
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
    // Initialize without Firebase for now
    await Firebase.initializeApp();
  }

  // Stripe config
  Stripe.publishableKey = publishKey;
  await Stripe.instance.applySettings();

  // ✅ Init GetStorage before runApp
  await GetStorage.init();

  // Initialize Firebase API after Firebase is properly set up
  // final firebaseApi = FirebaseApi();
  // await firebaseApi.initialize();

  // final notificationService = NotificationService();
  // await notificationService.initialize();

  Get.put(LanguageController(), permanent: true);
  Get.put(AuthController(), permanent: true);
  Get.lazyPut(() => MainController());

  // register AgreementWaiverViewController first
  Get.put(AgreementWaiverViewController(), permanent: true);

  // then register Stripe service
  Get.put(StripePaymentService(), permanent: true);
  Get.put(ECommerceStripePaymentService(), permanent: true);

  // System UI setup
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
    ),
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final LanguageController controller = Get.find();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GetMaterialApp(
        navigatorKey: navigatorKey,
        // builder: (context, child) {
        //   return MediaQuery(
        //     data: MediaQuery.of(
        //       context,
        //     ).copyWith(textScaler: TextScaler.linear(1)),
        //     child: child!,
        //   );
        // },
        theme: AppTheme.getLightTheme(),
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        title: 'Kissable',
        onGenerateTitle: (context) => S.current.appName,
        locale: controller.currentLocale.value,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        initialBinding: InitialBinding(), // ✅ inject dependencies

        /// todo : user app
        home: SplashView(),

        /// todo : e-commerce App
        // home: SubscriptionPackagesScreen(),
      );
    });
  }
}
