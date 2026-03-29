import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/controllers/auth_controller.dart';

import '../../const/Sizes.dart';
import '../../const/colors.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _loading = false;
  AuthController authController = Get.find();
  _resetPassword() async {
    setState(() => _loading = true);

    try {
      await authController.sendPasswordReset(_emailController.text.trim());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("reset_password_link_sent".tr)));
    } catch (e) {
      print('error66666666 $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("⚠️ ${'error'.tr}: $e")));
    }

    setState(() => _loading = false);
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Get.theme.primaryColor.withAlpha(
                    (0.1 * 255).toInt(),
                  ), // A light shade of your primary green
                  Get.theme.primaryColor, // Your main green color
                ],
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Get.isDarkMode
                      ? Colors.black
                      : Others
                            .borderColor, // Color of the shadow (use an opaque color)
                  blurRadius: 10.0, // How soft the shadow edges are
                  spreadRadius: 2.0, // How much the shadow expands
                  offset: Offset(0, 2),
                  // -----------------------------------------------------------------
                ),
              ],
            ),

            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    gapW40,
                    Text(
                      'forget_password'.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: Get.theme.scaffoldBackgroundColor == Colors.white
                            ? Get.theme.iconTheme.color
                            : Colors.white,
                        // size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          gapH10,
          Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: "email".tr,
                      border: OutlineInputBorder(),
                    ),
                    validator: (String? value) {
                      if (value!.isEmpty) {
                        return 'required_filed'.tr;
                      }
                      return null;
                    },
                  ),
                  gapH32,
                  SizedBox(
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _loading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                _resetPassword();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Primary.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 5,
                      ),
                      child: _loading
                          ? CircularProgressIndicator()
                          : Text(
                              "send_reset_link".tr,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
