import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final otpCtrl = TextEditingController();
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: Text('otp'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: otpCtrl, decoration: InputDecoration(labelText: 'otp'.tr)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => auth.verifyOTP(otpCtrl.text.trim()),
              child: Text('otp'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
