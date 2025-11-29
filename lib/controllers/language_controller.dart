import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final _box = GetStorage();
  final Rx<Locale> currentLocale = const Locale('en', 'US').obs;

  @override
  void onInit() {
    super.onInit();
    String? code = _box.read('lang_code');
    if (code != null) {
      if (code == 'bn') {
        currentLocale.value = const Locale('bn', 'BD');
      } else {
        currentLocale.value = const Locale('en', 'US');
      }
    }
  }

  void changeLanguage(String code) {
    Locale locale;
    if (code == 'bn') {
      locale = const Locale('bn', 'BD');
    } else {
      locale = const Locale('en', 'US');
    }
    currentLocale.value = locale;
    Get.updateLocale(locale);
    _box.write('lang_code', code);
  }
}
