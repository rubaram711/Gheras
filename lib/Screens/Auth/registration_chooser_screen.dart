import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Auth/login.dart';
import 'package:nomou/Screens/Auth/register_as_company.dart';
import 'package:nomou/Screens/Auth/register_as_student.dart';
import '../../controllers/auth_controller.dart';
import '../../Widgets/build_language_toggle.dart';
import '../../const/sizes.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../../const/colors.dart';


class RegistrationChooserScreen extends StatelessWidget {
   RegistrationChooserScreen({super.key});
   final kLightGreen = Others.textFieldBackground;
   final kPrimaryGreen = Primary.primary;
   final themeCtrl = Get.find<ThemeController>();
   final localeCtrl = Get.find<LocaleController>();
    final AuthController authCtrl = Get.find();
   final emailController = TextEditingController();
   final passwordController = TextEditingController();


  // Helper method for the selection buttons
  Widget _buildSelectionButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          border: Border.all(color: Others.fieldTextsBorder, width: 1.5),
          borderRadius: BorderRadius.circular(34),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: kPrimaryGreen),
            gapW10,
            Text(
              text,
              style:  TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryGreen,
              ),
            ),


          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              gapH100,
              // Gheras Logo and Name
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children:  [
                    Icon(Icons.eco, color: kPrimaryGreen),
                    SizedBox(width: 4),
                    Text(
                      'Gheras',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryGreen,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              // Language Toggle
              BuildLanguageToggle(),

              gapH56,
              // "تسجيل جديد" Title
              Text(
                'register'.tr,
                style: Get.theme.textTheme.headlineLarge,
                // style: TextStyle(
                //   fontSize: 30,
                //   fontWeight: FontWeight.bold,
                //   // color: Colors.black,
                // ),
              ),
              gapH10,
              // "اختر حساب التسجيل" subtitle
               Text(
                'select_registration_account'.tr,
                 style: Get.theme.textTheme.bodyMedium!.copyWith(fontSize: 18),
                // style: TextStyle(
                //   fontSize: 18,
                //   color: Colors.black54,
                // ),
              ),

              gapH40,
              // Student Button
              _buildSelectionButton(
                text: 'student'.tr,
                icon: Icons.school_outlined, // Icon for student (hat)
                onTap: () {
                  Get.offAll(() => RegisterAsStudent());
                },
              ),

              gapH20,
              // Company Button
              _buildSelectionButton(
                text: 'company'.tr,
                icon: Icons.work_outline, // Icon for company (briefcase)
                onTap: () {
                  Get.offAll(() => RegisterAsCompany());
                },
              ),

             gapH180, // Spacer

              // "Already have an account? Login Now" text
              InkWell(
                onTap: (){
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
                        TextSpan(text: 'do_have_account'.tr,style: Get.theme.textTheme.titleMedium,),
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
    );
  }
}
