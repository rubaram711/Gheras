import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../const/functions.dart';
import '../controllers/profile_controller.dart';

class ReusableAddPhotoCircle extends StatelessWidget {
  const ReusableAddPhotoCircle({super.key,this.rad=48,this.iconSize=80});
final double rad;
final double iconSize;
  @override
  Widget build(BuildContext context) {
    ProfileController controller = Get.find();
    // var userPhoto= box.read("user")['photo']??'';
    return GetBuilder<ProfileController>(
      builder: (context) {
        return InkWell(
          onTap: controller.updateUserPhoto,
          child: CircleAvatar(
            radius: rad,
            backgroundColor: Colors.grey,
            backgroundImage: controller.userPhoto!=''
                // ? MemoryImage(base64Decode(userPhoto!))
                ? MemoryImage(base64Decode(controller.userPhoto))
                : null,
            child:controller.userPhoto.isEmpty
                ? Icon(
              Icons.person_outline,
              size: iconSize,
              color: Get.theme.primaryColor,
            )
                : null,
          ),
        );
      }
    );
  }
}
