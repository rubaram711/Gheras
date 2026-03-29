import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../Widgets/build_language_toggle.dart';
import '../../Widgets/build_text_field.dart';
import '../../Widgets/reusable_logo.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import 'login.dart';

class RegisterAsStudent extends StatelessWidget {
  RegisterAsStudent({super.key});

  final kLightGreen = Others.textFieldBackground;

  final kPrimaryGreen = Primary.primary;

  final themeCtrl = Get.find<ThemeController>();

  final localeCtrl = Get.find<LocaleController>();

   final AuthController authCtrl = Get.find();

  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final phoneController = TextEditingController();
  final facultyController = TextEditingController();
  final idNumberController = TextEditingController();
  final universityNameController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                gapH100,
                ReusableLogo(),
                gapH20,
                // Language Toggle
                BuildLanguageToggle(),

                gapH56,
                // "تسجيل الدخول" Title
                Center(
                  child: Text(
                    'register_new_account'.tr,
                    style: Get.theme.textTheme.headlineLarge,
                  ),
                ),

                gapH32,
                BuildTextFieldWithText(
                  text: 'email'.tr,
                  hintText: 'fhdfa@wxapml.com',
                  icon: Icons.email,
                  textEditingController: emailController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'name'.tr,
                  hintText: 'enter_your_name'.tr,
                  icon: Icons.person_outline,
                  textEditingController: nameController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'phone'.tr,
                  hintText: '+966 5454156415152',
                  icon: Icons.phone,
                  textEditingController: phoneController,
                ),
                gapH16,
                BuildTextFieldWithNumericText(
                  text: 'id_number'.tr,
                  hintText: '454156415152',
                  icon: Icons.school_outlined,
                  textEditingController: idNumberController,
                ),
                gapH16,
                BuildTextFieldWithNumericText(
                  text: 'age'.tr,
                  hintText:'enter_your_age'.tr,
                  icon: Icons.email,
                  textEditingController: ageController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'university_name'.tr,
                  hintText: 'optional'.tr,
                 icon: Icons.school_outlined,
                  textEditingController: universityNameController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'faculty'.tr,
                  hintText: 'optional'.tr,
                  textEditingController: facultyController,
                  icon: Icons.school_outlined,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'password'.tr,
                  hintText:'',
                  icon: Icons.lock_outline,
                  textEditingController: passwordController,
                  // isPassword: true,
                ),

                gapH70,
                // Login Button
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await authCtrl.register(
                          name: nameController.text,
                          email: emailController.text,
                          password: passwordController.text,
                          type: 'student',
                          phone: phoneController.text,
                          age: int.parse(ageController.text),
                          faculty: facultyController.text,
                          universityName: universityNameController.text,
                          idNumber: int.parse(
                            idNumberController.text,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 5,
                    ),
                    child: Obx(
                      () => authCtrl.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              'register'.tr,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ),
                gapH20, // Spacer
                // "Already have an account? Login Now" text
                InkWell(
                  onTap: () {
                    Get.offAll(() => LoginScreen());
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: RichText(
                      textAlign: TextAlign.center,
                      // textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                      text: TextSpan(
                        style: const TextStyle(fontSize: 16),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'do_have_account'.tr,
                            style: Get.theme.textTheme.titleMedium,
                          ),
                          TextSpan(
                            text: 'login_now'.tr,
                            style: TextStyle(
                              color: Others.fieldTextsBorder,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                gapH100,
                // const SizedBox(height: 50),
                // Bottom indicator bar placeholder
                // Center(
                //   child: Container(
                //     width: 134,
                //     height: 5,
                //     decoration: BoxDecoration(
                //       color: Colors.black,
                //       borderRadius: BorderRadius.circular(2.5),
                //     ),
                //   ),
                // ),
                // gapH10,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
