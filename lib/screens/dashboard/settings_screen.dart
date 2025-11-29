import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/language_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final lang = Get.find<LanguageController>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              subtitle: Text(lang.currentLocale.value.languageCode == 'bn' ? 'বাংলা' : 'English'),
              onTap: () {
                // toggle example
                if (lang.currentLocale.value.languageCode == 'bn') {
                  lang.changeLanguage('en');
                } else {
                  lang.changeLanguage('bn');
                }
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => auth.logout(),
            ),
          ],
        ),
      ),
    );
  }
}
