import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final auth = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('login'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailCtrl, decoration: InputDecoration(labelText: 'email'.tr)),
            TextField(controller: passwordCtrl, decoration: InputDecoration(labelText: 'password'.tr), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => auth.login(emailCtrl.text.trim(), passwordCtrl.text.trim()),
              child: Text('login'.tr),
            ),
            TextButton(
              onPressed: () => Get.toNamed('/signup'),
              child: Text('signup'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
