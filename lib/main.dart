import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:firebase_app_check/firebase_app_check.dart';

import 'routes/app_routes.dart';
import 'controllers/language_controller.dart';
import 'translations/app_translations.dart';
import 'services/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize local storage
  await GetStorage.init();

  // Initialize Firebase
  await FirebaseService.initialize();
  print("✅ Firebase Initialized!");

  // Activate Firebase App Check
  await FirebaseAppCheck.instance.activate(
    // Web platform - replace with your actual site key
    webProvider: ReCaptchaV3Provider('YOUR_WEB_SITE_KEY'),

    // Android platform - debug provider for development
    androidProvider: AndroidProvider.debug,
    // Production: AndroidProvider.playIntegrity,

    // iOS platform - debug provider for development
    appleProvider: AppleProvider.debug,
    // Production: AppleProvider.appAttest,
  );
  print("✅ Firebase App Check Activated!");

  // Register GetX controllers
  Get.put(LanguageController());

  // Run the app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final langCtrl = Get.find<LanguageController>();

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Opty P2E',
        translations: AppTranslations(),
        locale: langCtrl.currentLocale.value,
        fallbackLocale: const Locale('en', 'US'),
        initialRoute: AppRoutes.splash,
        getPages: AppRoutes.pages,
      ),
    );
  }
}
