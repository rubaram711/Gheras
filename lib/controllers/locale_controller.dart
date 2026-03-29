import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  final _box = GetStorage();
  static const _key = 'selectedLanguage';

  late String _langCode;

  /// getter used by main.dart
  Locale get currentLocale => Locale(_langCode);

  @override
  void onInit() {
    super.onInit();
    _langCode = _box.read(_key) as String? ?? 'en';
    // apply saved locale immediately
    Get.updateLocale(Locale(_langCode));
  }

  void changeLanguage(String langCode) {
    _langCode = langCode;
    Get.updateLocale(Locale(langCode));
    _box.write(_key, langCode);
  }
}
