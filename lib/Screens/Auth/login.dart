import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Auth/registration_chooser_screen.dart';
import 'package:nomou/Screens/Auth/reset_password.dart';
import '../../controllers/auth_controller.dart';
import '../../Widgets/build_language_toggle.dart';
import '../../Widgets/build_text_field.dart';
import '../../Widgets/reusable_logo.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import '../FCM/services.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final kLightGreen = Others.textFieldBackground;

  final kPrimaryGreen = Primary.primary;

  final themeCtrl = Get.find<ThemeController>();

  final localeCtrl = Get.find<LocaleController>();

   final AuthController authCtrl = Get.find();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final Color scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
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
                Text('login'.tr, style: Get.theme.textTheme.headlineLarge),

                gapH32,
                // Email Input Field
                BuildTextField(
                  hintText: 'email'.tr,
                  icon: Icons.email,
                  textEditingController: emailController,
                ),
                gapH16,
                // Password Input Field
                BuildTextField(
                  hintText: 'password'.tr,
                  icon: Icons.lock_outline,
                  textEditingController: passwordController,
                  isPassword: true,
                ),

                gapH16,
                // "Remember Me" and "Forgot Password" Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // "Remember Me" Checkbox and Text (This should be on the right in RTL)
                    // Use Directionality for fine-tuning text alignment
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(
                          () => Checkbox(
                            value: authCtrl.isRememberMeChecked.value,
                            onChanged: (bool? newValue) {
                              authCtrl.setIsRememberMeChecked(newValue!);
                            },
                            checkColor: kPrimaryGreen,
                            fillColor: WidgetStateProperty.resolveWith<Color>((
                              Set<WidgetState> states,
                            ) {
                              if (states.contains(WidgetState.selected)) {
                                return scaffoldBgColor;
                              }
                              return scaffoldBgColor;
                            }),
                            side: WidgetStateBorderSide.resolveWith((
                              Set<WidgetState> states,
                            ) {
                              return BorderSide(
                                color: kPrimaryGreen,
                                width: 2.0,
                              );
                            }),
                          ),
                        ),
                        Text('remember_me'.tr, style: TextStyle(fontSize: 14)),
                      ],
                    ),

                    // "Forgot Password" text (This should be on the left in RTL)
                    InkWell(
                      onTap: (){
                        Get.to(()=>ForgetPasswordScreen());
                      },
                      child: Text(
                        'forget_password'.tr,
                        style: TextStyle(
                          color: kPrimaryGreen,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                gapH32,
                // Login Button
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await authCtrl.login(
                          emailController.text,
                          passwordController.text,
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
                              'login'.tr,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ),

                gapH100,
                // "Don't have an account? Register Now" text
                InkWell(
                  onTap: () {
                    print('object6++++++++++');
                    // sendTestNotificationViaHttp();
                    Get.offAll(() => RegistrationChooserScreen());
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
                            text: 'do_not_have_account'.tr,
                            style: Get.theme.textTheme.titleMedium,
                          ),
                          TextSpan(
                            text: 'register_now'.tr,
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
