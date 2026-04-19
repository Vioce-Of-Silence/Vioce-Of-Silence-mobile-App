import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:voice_of_silence/view/dashboard_screen/dashboard_screen.dart';
import 'package:voice_of_silence/view/splash_screen/splah_screen.dart';
import 'controller/language_controller.dart';
import 'controller/themeController.dart';
import 'core/localization/app_translations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/theme.dart';

Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("BG Message: ${message.notification?.title}");
}


void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);

  // final token = await FirebaseMessaging.instance.getToken();
  // print("FCM TOKEN: $token");

  // Initialize OneSignal
  //await NotificationService.initialize();

  Get.put(LanguageController());
  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();
    final ThemeController themeController = Get.put(ThemeController());

    return Obx(() => GetMaterialApp(
      title: 'Voice of Silence',
      debugShowCheckedModeBanner: false,
      enableLog: true,
      defaultTransition: Transition.fadeIn,
      opaqueRoute: Get.isOpaqueRouteDefault,
      popGesture: Get.isPopGestureEnable,

      // Locale selected by user
      translations: AppTransactions(),
      locale: languageController.currentLocale.value,

      // Fallback
      fallbackLocale: const Locale('en', 'US'),

      // Supported locales
      supportedLocales: LanguageController.supportedLanguages
          .map((lang) => Locale(lang.code, lang.country))
          .toList(),

      // Delegates
      localizationsDelegates:  [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: themeController.themeMode.value,

      home: DashboardScreen(),
    )
    );
  }
}


