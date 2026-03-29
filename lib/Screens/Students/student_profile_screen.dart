import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Auth/edit_student_account.dart';
import 'package:nomou/controllers/profile_controller.dart';
import 'package:nomou/const/Sizes.dart';
import 'package:nomou/const/functions.dart';
import '../../Widgets/add_photo_circle.dart';
import '../../const/colors.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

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
    final List<String> tabs = [
      'settings'.tr,
      'certificates'.tr,
      'about_me'.tr,
      'my_cv'.tr,
    ];
    final List<Widget> tabsContent = [
      SettingsContent(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      MyCertificates(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      AboutMe(),
      MyCV(),
    ];
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              // ClipPath(
              //   clipper: BottomCurveClipper(),
              //   child:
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
                                .borderColor, // Color of the shadow (use an opaque color)
                      blurRadius: 10.0, // How soft the shadow edges are
                      spreadRadius: 2.0, // How much the shadow expands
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
                      'settings'.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    gapH12,
                    ReusableAddPhotoCircle(),
                    // CircleAvatar(
                    //   radius: 48,
                    //   backgroundColor: Colors.grey,
                    //   child: Icon(
                    //     Icons.person_outline,
                    //     size: 80,
                    //     color: Get.theme.primaryColor,
                    //   ),
                    // ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_outline),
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
                    // CircleAvatar(
                    //   radius: 35,
                    //   backgroundImage: NetworkImage(currentUser["image"]),
                    // ),
                    // const SizedBox(width: 15),
                    // Column(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   children: [
                    //     Text(
                    //       currentUser["name"],
                    //       style: const TextStyle(
                    //         color: Colors.white,
                    //         fontSize: 20,
                    //         fontWeight: FontWeight.bold,
                    //       ),
                    //     ),
                    //     Text(
                    //       currentUser["email"],
                    //       style: const TextStyle(color: Colors.white70),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
              // ),
              gapH28,
              // Tabs (About / Certificates / Settings) — we show Settings by default
              Obx(
                () => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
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
              Obx(
                () => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8,
                  ),
                  child: tabsContent[profileController.selectedIndex.value],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsContent extends StatelessWidget {
  const SettingsContent({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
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
                activeThumbColor: Primary.primary,
              ),
            ],
          ),
        ),

        gapH16,

        // Other settings rows (notifications, edit account, logout) — static icons like image
        Row(
          children: [
            Expanded(
              child: Text(
                'notifications'.tr,
                style: TextStyle(
                  fontSize: 16,
                  color: Get.isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
            ),
            Switch.adaptive(value: false, onChanged: (v) {}),
          ],
        ),

        gapH12,

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.edit, color: Primary.primary),
          title: Text(
            'edit_account'.tr,
            style: TextStyle(
              color: Get.isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
          onTap: () {
            Get.to(() => EditMyStudentAccount());
          },
        ),

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.logout_rounded, color: Primary.primary),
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

class MyCertificates extends StatelessWidget {
  const MyCertificates({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    ProfileController controller = Get.find();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'certificates'.tr,
            style: TextStyle(
              fontSize: 20,
              color: Get.theme.textTheme.bodyMedium!.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // gapH16,
        GetBuilder<ProfileController>(
          builder: (controller) {
            return SizedBox(
              height: 220,
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: controller.certificates.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (_, index) => ListTile(
                  leading: const Icon(Icons.school_rounded),
                  title: Text(controller.certificates[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => controller.removeCertificate(
                      controller.certificates[index],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        Center(
          child: SizedBox(
            height: 55,
            child: ElevatedButton(
              onPressed: () => controller.addCertificateDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Primary.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 5,
              ),
              child: Text(
                'add_new_certificate'.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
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
    String aboutMe = box.read('user')['aboutMe'];
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH28,
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'about_me'.tr,
                style: TextStyle(
                  fontSize: 20,
                  color: Get.theme.textTheme.bodyMedium!.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        gapH16,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(aboutMe),
        ),
      ],
    );
  }
}

class MyCV extends StatelessWidget {
  const MyCV({super.key});
  @override
  Widget build(BuildContext context) {
    ProfileController controller = Get.find();
    String aboutMe = box.read('user')['aboutMe'];
    return  GetBuilder<ProfileController>(
        builder: (cont) {
          return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gapH28,
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'my_cv'.tr,
                    style: TextStyle(
                      fontSize: 20,
                      color: Get.theme.textTheme.bodyMedium!.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            gapH16,

            cont.cvBase64 == ''
                    ? SizedBox.shrink()
                    : GestureDetector(
                  onTap: () {
                    if (cont.cvBase64 != '') {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (_) => Dialog(
                          backgroundColor: Colors.transparent,
                          insetPadding: EdgeInsets.all(10),
                          child: Stack(
                            alignment: Alignment.topRight,
                            children:
                            [
                              Container(
                                height: Get.height*0.7,
                                // padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.9),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: InteractiveViewer(
                                  child: Image.memory(
                                    base64Decode(cont.cvBase64),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              // زر الإغلاق
                              Positioned(
                                top: 10,
                                right: 10,
                                child: GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.close, size: 20, color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                      image: cont.cvBase64 != ''
                          ? DecorationImage(
                        image: MemoryImage(
                          base64Decode(cont.cvBase64),
                        ),
                        fit: BoxFit.cover,
                      )
                          : null,
                    ),
                    child: cont.cvBase64 == ''
                        ? Center(
                      child: Text(
                        'no_image'.tr,
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                        : null,
                  ),
                ),

            gapH32,
            Center(
              child: SizedBox(
                height: 55,
                width: 200,
                child: ElevatedButton(
                  onPressed: controller.updateUserCV,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Primary.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    cont.cvBase64=='' ?'add_cv'.tr:'update_cv'.tr,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }
    );
  }
}
