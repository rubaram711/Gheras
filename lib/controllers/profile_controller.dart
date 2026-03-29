import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileController extends GetxController {
  final selectedIndex = 0.obs;

  final _picker = ImagePicker();
  final box = GetStorage();

  String userPhoto = '';
  String cvBase64 = '';
  RxBool isUploading = false.obs;
  List certificates =  [];
  String aboutMe =  '';

  @override
  void onInit() {
    super.onInit();
    // تحميل الصورة من التخزين عند فتح التطبيق
    final user = box.read('user') ?? {};
    userPhoto = user['photo'] ?? '';
    certificates = user["certificates"] ?? [];
    aboutMe = user["aboutMe"] ?? '';
    cvBase64 = user["cvBase64"] ?? '';
  }



  Future<void> updateUserPhoto() async {
    try {
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      isUploading.value = true;

      final fileBytes = await File(picked.path).readAsBytes();
      final base64Image = base64Encode(fileBytes);

      final uid = box.read("uid");

      // حفظ في Firestore
      await FirebaseFirestore.instance.collection("Users").doc(uid).set({
        "photo": base64Image,
      },SetOptions(merge: true));

      // حفظ محلي
      final user = box.read("user") ?? {};
      user["photo"] = base64Image;
      await box.write("user", user);

      userPhoto = base64Image;
      update();
      Get.back();
      Get.snackbar("done".tr, "profile_photo_updated_successfully".tr);
    } catch (e) {
      Get.back();
      Get.snackbar("error".tr, e.toString());
    } finally {
      isUploading.value = false;
    }
  }



  Future<void> removeCertificate(String title) async {
    final uid = box.read('uid');

    await FirebaseFirestore.instance.collection('Users').doc(uid).update({
      "certificates": FieldValue.arrayRemove([title])
    });

    // تحديث التخزين المحلي
    final userData = box.read('user');
    if (userData != null) {
      (userData["certificates"] as List).remove(title);
      box.write("user", userData);
      certificates=userData["certificates"];
      update();
    }

    Get.snackbar("done".tr, "certificate_removed_successfully".tr);
  }


  List<String> getUserCertificates() {
    final user = box.read('user');
    return (user?['certificates'] as List<dynamic>?)
        ?.map((e) => e.toString())
        .toList()
        ?? [];
  }

  Future<void> addCertificateDialog(BuildContext context) async {
    final TextEditingController certController = TextEditingController();

    Get.defaultDialog(
      title: "add_new_certificate".tr,
      // titleStyle: ,
      radius: 12,
      content: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextField(
              controller: certController,
              decoration: InputDecoration(
                labelText: "title".tr,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => isUploading.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () async {
                final title = certController.text.trim();
                if (title.isEmpty) return;

                isUploading.value = true;

                final uid = box.read('uid');

                // تحديث Firestore
                await FirebaseFirestore.instance.collection('Users').doc(uid).update({
                  "certificates": FieldValue.arrayUnion([title])
                });

                // تحديث التخزين المحلي
                final userData = box.read('user') ?? {};
                List certs = userData["certificates"] ?? [];
                if (!certs.contains(title)) {
                  certs.add(title);
                  userData["certificates"] = certs;
                  box.write("user", userData);
                  certificates=certs;
                }
                update();
                isUploading.value = false;
                Get.back(); // اغلاق الديالوج
                Get.snackbar("done".tr, "certificate_added_successfully".tr);
              },
              child: Text("add".tr),
            )),
          ],
        ),
      ),
    );
  }



  Future<void> updateUserCV() async {
    try {
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      isUploading.value = true;

      final fileBytes = await File(picked.path).readAsBytes();
      final base64Image = base64Encode(fileBytes);

      final uid = box.read("uid");

      // حفظ في Firestore
      await FirebaseFirestore.instance.collection("Users").doc(uid).set({
        "cvBase64": base64Image,
      },SetOptions(merge: true));

      // حفظ محلي
      final user = box.read("user") ?? {};
      user["cvBase64"] = base64Image;
      await box.write("user", user);

      cvBase64 = base64Image;
      update();
      Get.back();
      Get.snackbar("done".tr, "profile_CV_updated_successfully".tr);
    } catch (e) {
      Get.back();
      Get.snackbar("error".tr, e.toString());
    } finally {
      isUploading.value = false;
    }
  }
}
