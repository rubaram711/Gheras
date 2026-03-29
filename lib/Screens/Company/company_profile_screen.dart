import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/controllers/profile_controller.dart';
import 'package:nomou/const/Sizes.dart';
import 'package:nomou/const/functions.dart';
import '../../Widgets/add_photo_circle.dart';
import '../../const/colors.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../Auth/edit_company_account.dart';

class CompanyProfileScreen extends StatelessWidget {
  const CompanyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl = Get.find<ThemeController>();
    final localeCtrl = Get.find<LocaleController>();
    ProfileController profileController = Get.put(ProfileController());

    final Color activeColor = Get.isDarkMode ? Primary.primary : Primary.moss;
    final Color inactiveColor = Get.isDarkMode
        ? Colors.white70
        : Colors.black54;
    final user = box.read('user');
    final List<String> tabs = ['settings'.tr, 'contact_information'.tr, 'about_company'.tr];
    final List<Widget> tabsContent = [
      SettingsContent(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      MyContactInformation(themeCtrl: themeCtrl, localeCtrl: localeCtrl,),
      AboutMe(),
    ];
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 280,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Get.theme.primaryColor.withAlpha((0.1 * 255).toInt()),
                      Get.theme.primaryColor,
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
                          .borderColor,
                      blurRadius: 10.0,
                      spreadRadius: 2.0,
                      offset: Offset(0, 2),
                      // -----------------------------------------------------------------
                    ),
                  ],
                ),

                width: double.infinity,
                padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
                child: Column(
                  children: [
                    gapH12,
                    Text(
                      tabs[profileController.selectedIndex.value],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    gapH12,
                    ReusableAddPhotoCircle(),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.business_center),
                        gapW6,
                        Text(
                          user['name'],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Get.isDarkMode
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.email, size: 18),
                        gapW6,
                        Text(
                          user['email'],
                          style: TextStyle(
                            color: Get.isDarkMode
                                ? Colors.white
                                : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // ),
              gapH28,
              Obx(
                    () => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(tabs.length, (index) {
                      final bool isSelected =
                          profileController.selectedIndex.value == index;
                      return Expanded(
                        child: InkWell(
                          onTap: () {
                            profileController.selectedIndex.value = index;
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // الخط الأخضر فوق النص
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,
                                height: 2,
                                margin: const EdgeInsets.only(bottom: 15),
                                color: isSelected
                                    ? activeColor
                                    : Colors.transparent,
                              ),
                              // النص
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(
                                  tabs[index],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: isSelected
                                        ? activeColor
                                        : inactiveColor,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              Obx(() => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8,
                ),
                child: tabsContent[ profileController.selectedIndex.value],
              ),)
            ],
          ),
        ),
      ),
    );
  }


}

class SettingsContent extends StatelessWidget {
  const SettingsContent({super.key, required this.themeCtrl, required this.localeCtrl});
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Language row
        Row(
          children: [
            Expanded(
              child: Text(
                'language'.tr,
                style: TextStyle(
                  fontSize: 16,
                  color: Get.isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
            ),
            // Language buttons
            ElevatedButton(
              onPressed: () => localeCtrl.changeLanguage('ar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.locale?.languageCode == 'ar'
                    ? Primary.primary
                    : Colors.transparent,
                foregroundColor: Get.locale?.languageCode == 'ar'
                    ? Colors.white
                    : (Get.isDarkMode ? Colors.white : Colors.black87),
                elevation: 0,
                side: BorderSide(
                  color: Get.locale?.languageCode == 'ar'
                      ? Colors.transparent
                      : Colors.grey.shade300,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('arabic'.tr),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () => localeCtrl.changeLanguage('en'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.locale?.languageCode == 'en'
                    ? Primary.primary
                    : Colors.transparent,
                foregroundColor: Get.locale?.languageCode == 'en'
                    ? Colors.white
                    : (Get.isDarkMode ? Colors.white : Colors.black87),
                elevation: 0,
                side: BorderSide(
                  color: Get.locale?.languageCode == 'en'
                      ? Colors.transparent
                      : Colors.grey.shade300,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('english'.tr),
            ),
          ],
        ),

        gapH16,

        // Dark mode row
        Obx(
              () => Row(
            children: [
              Expanded(
                child: Text(
                  'dark_mode'.tr,
                  style: TextStyle(
                    fontSize: 16,
                    color: Get.isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              Switch.adaptive(
                value: themeCtrl.isDarkMode.value,
                onChanged: (v) => themeCtrl.toggleTheme(),
                activeThumbColor: Primary.primary ,
              ),
            ],
          ),
        ),
        gapH12,
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading:  Icon(Icons.edit, color: Primary.primary),
          title: Text(
            'edit_account'.tr,
            style: TextStyle(
              color: Get.isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          onTap: () {
            Get.to(() => EditMyCompanyAccount());
          },
        ),

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading:  Icon(Icons.logout_rounded, color: Primary.primary),
          title: Text(
            'logout'.tr,
            style: TextStyle(
              color: Get.isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          onTap: () {
            logoutUser();
          },
        ),
      ],
    );
  }
}


class MyContactInformation extends StatelessWidget {
  const MyContactInformation({super.key, required this.themeCtrl, required this.localeCtrl});
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    var user= box.read("user");
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH28,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text('contact_information'.tr, style:TextStyle(
            fontSize:  20,
            color:  Get.theme.textTheme.bodyMedium!.color,
            fontWeight: FontWeight.bold
          ),),
        ),
        gapH16,
        user['location']!=''? ListTile(
          leading: const Icon(Icons.location_on),
          title: Text('${'address'.tr}: ${user['location']??''}'),
        )
        :SizedBox.shrink(),
        ListTile(
          leading: const Icon(Icons.email),
          title: Text('${'email'.tr}: ${user['email']??''}'),
        ),
        ListTile(
          leading: const Icon(Icons.phone),
          title: Text('${'phone'.tr}: ${user['phone']??''}'),
        ),
      ],
    );
  }
}


class AboutMe extends StatelessWidget {
  const AboutMe({super.key});
  @override
  Widget build(BuildContext context) {
    ProfileController controller = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH28,
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('about_me'.tr, style:TextStyle(
                  fontSize:  20,
                  color:  Get.theme.textTheme.bodyMedium!.color,
                  fontWeight: FontWeight.bold
              ),),
            ),
          ],
        ),
        gapH16,
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(controller.aboutMe)),
      ],
    );
  }
}

