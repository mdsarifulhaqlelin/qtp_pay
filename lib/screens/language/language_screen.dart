import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/language_controller.dart';
import '../../routes/app_routes.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final langCtrl = Get.find<LanguageController>();

    return Scaffold(
      appBar: AppBar(title: Text('choose_language'.tr)),
      body: ListView(
        children: [
          ListTile(
            leading: const Text('🇧🇩', style: TextStyle(fontSize: 28)),
            title: const Text('বাংলা'),
            onTap: () {
              langCtrl.changeLanguage('bn');
              Get.toNamed(AppRoutes.signup);
            },
          ),
          ListTile(
            leading: const Text('🇺🇸', style: TextStyle(fontSize: 28)),
            title: const Text('English'),
            onTap: () {
              langCtrl.changeLanguage('en');
              Get.toNamed(AppRoutes.signup);
            },
          ),
        ],
      ),
    );
  }
}
