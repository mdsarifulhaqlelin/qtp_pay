import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final auth = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('signup'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              TextField(controller: emailCtrl, decoration: InputDecoration(labelText: 'email'.tr)),
              TextField(controller: passwordCtrl, decoration: InputDecoration(labelText: 'password'.tr), obscureText: true),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => auth.signup(emailCtrl.text.trim(), passwordCtrl.text.trim()),
                child: Text('signup'.tr),
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.login),
                child: Text('login'.tr),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
