import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nomou/const/Sizes.dart';

import '../const/colors.dart';

class BuildTextField extends StatelessWidget {
  const BuildTextField({
    super.key, required this.hintText, required this.icon, required this.textEditingController,this.isPassword=false
  });
  final String hintText;
  final IconData icon;
  final TextEditingController textEditingController;
  final bool isPassword;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Others.textFieldBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Others.fieldTextsBorder, width: 2),
      ),
      child: TextFormField(
        style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14),
        controller: textEditingController,
        obscureText: isPassword,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          // suffixIcon: Get.locale?.languageCode == 'ar'
          //     ? Icon(icon, color: Primary.earth)
          //     : null, // Use suffixIcon for RTL layout
          prefixIcon:
              // Get.locale?.languageCode == 'en'
              //     ?
              Icon(icon, color: Primary.earth),
          // : null, // Use suffixIcon for RTL layout
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'required_filed'.tr;
          }
          return null;
        },
        // style: const TextStyle(color: Colors.black),
      ),
    );
  }
}


class BuildTextFieldWithText extends StatelessWidget {
  const BuildTextFieldWithText({
    super.key, required this.text, required this.icon, required this.textEditingController,this.isPassword=false, required this.hintText
  });
  final String text;
  final String hintText;
  final IconData icon;
  final TextEditingController textEditingController;
  final bool isPassword;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: Get.theme.textTheme.bodyMedium!.copyWith(fontSize: 18),
        ),
        gapH2,
        Container(
          decoration: BoxDecoration(
            color: Others.textFieldBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Others.fieldTextsBorder, width: 2),
          ),
          child: TextFormField(
            style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14),
            controller: textEditingController,
            obscureText: isPassword,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
              prefixIcon:
                  Icon(icon, color: Primary.earth),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'required_filed'.tr;
              }
              return null;
            },
            // style: const TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }
}


class BuildTextFieldWithNumericText extends StatelessWidget {
  const BuildTextFieldWithNumericText({
    super.key, required this.text, required this.icon, required this.textEditingController,this.isPassword=false, required this.hintText
  });
  final String text;
  final String hintText;
  final IconData icon;
  final TextEditingController textEditingController;
  final bool isPassword;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: Get.theme.textTheme.bodyMedium!.copyWith(fontSize: 18),
        ),
        gapH2,
        Container(
          decoration: BoxDecoration(
            color: Others.textFieldBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Others.fieldTextsBorder, width: 2),
          ),
          child: TextFormField(
            style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14),
            controller: textEditingController,
            obscureText: isPassword,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
              prefixIcon:
                  Icon(icon, color: Primary.earth),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'required_filed'.tr;
              }
              return null;
            },
            // style: const TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }
}
