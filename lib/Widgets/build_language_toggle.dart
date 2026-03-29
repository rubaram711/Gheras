import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/const/colors.dart';

import '../controllers/locale_controller.dart';


class BuildLanguageToggle extends StatelessWidget {
  const BuildLanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final localeCtrl = Get.find<LocaleController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            localeCtrl.changeLanguage('en');
          },
          child: Text(
            'english'.tr,
            style: TextStyle(
              color: Get.locale?.languageCode == 'en'
                  ? Primary.primary
                  : Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(width: 1, height: 20, color: Colors.grey),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            localeCtrl.changeLanguage('ar');
          },
          child: Text(
            'arabic'.tr,
            style: TextStyle(
              color: Get.locale?.languageCode == 'en'
                  ? Colors.grey
                  : Primary.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
