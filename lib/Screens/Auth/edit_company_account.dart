import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../Widgets/build_text_field.dart';
import 'package:nomou/controllers/auth_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';

class EditMyCompanyAccount extends StatelessWidget {
  EditMyCompanyAccount({super.key});

  final themeCtrl = Get.find<ThemeController>();
  final localeCtrl = Get.find<LocaleController>();
  final AuthController authCtrl = Get.find();
  final box = GetStorage();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final companyTypeController = TextEditingController();
  final aboutMeController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final user = box.read('user') ?? {};

    print('company $user');
    nameController.text = user['name'] ?? '';
    phoneController.text = user['phone'] ?? '';
    companyTypeController.text = user['companyType'] ?? '';
    locationController.text = user['location'] ?? '';
    aboutMeController.text = user['aboutMe'] ?? '';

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
              children: [
                gapH56,
                Row(mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_ios,color:  Get.theme.textTheme.headlineLarge!.color,))
                ],),
                Center(
                  child: Text(
                    'edit_my_account'.tr,
                    style: Get.theme.textTheme.headlineLarge,
                  ),
                ),
                gapH32,

                BuildTextFieldWithText(
                  text: 'company_name'.tr,
                  hintText: 'enter_your_name'.tr,
                  icon: Icons.business_center,
                  textEditingController: nameController,
                ),
                gapH16,

                BuildTextFieldWithText(
                  text: 'phone'.tr,
                  hintText: '+966 00 000 0000',
                  icon: Icons.phone,
                  textEditingController: phoneController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'company_type'.tr,
                  hintText: 'company_type_category'.tr,
                  icon: Icons.business_center,
                  textEditingController: companyTypeController,
                ),
                gapH16,
                BuildTextFieldWithText(
                  text: 'location'.tr,
                  hintText: 'enter_your_location',
                  icon: Icons.location_on,
                  textEditingController: locationController,
                ),
                gapH16,
                Text('about_me'.tr, style: Get.theme.textTheme.titleMedium),
                const SizedBox(height: 5),
                TextField(
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 14),
                  controller: aboutMeController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Others.textFieldBackground,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                gapH40,

                // Update Button
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await authCtrl.updateCompanyAccount(
                          name: nameController.text,
                          phone: phoneController.text,
                          location: locationController.text,
                          companyType: companyTypeController.text,
                          aboutMe: aboutMeController.text,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Primary.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 5,
                    ),
                    child: Obx(() => authCtrl.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text('update'.tr,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ))),
                  ),
                ),

                gapH100,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
