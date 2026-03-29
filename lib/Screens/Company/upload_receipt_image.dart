import 'dart:convert';
import 'dart:ui' as BorderType;

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:nomou/Screens/Company/Tasks/show_employees.dart';
import 'package:nomou/Widgets/reusable_notification_card.dart';
import 'package:nomou/const/Sizes.dart';
import '../../controllers/home_controller.dart';
import '../../Widgets/reusable_state_card.dart';
import '../../Widgets/reusable_white_card.dart';
import '../../const/colors.dart';
import '../../controllers/task_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import '../../models/task_model.dart';
import 'Tasks/create_task_view.dart';
import 'Tasks/task_card.dart';

class UploadReceiptView extends StatelessWidget {
  final TaskModel task;
  final TasksController controller = Get.find();
  final ThemeController themeController = Get.find();

  UploadReceiptView({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    controller.base64ImageReceipt='';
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
            padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                gapW40,
                Text(
                  'upload_receipt'.tr,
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
          ),
          gapH20,
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GetBuilder<TasksController>(
              builder: (cont) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // مربع الرفع
                    GestureDetector(
                      onTap: () => controller.pickReceipt(),
                      child: DottedBorder(
                        options: RectDottedBorderOptions(
                          dashPattern: [6, 4],
                          color: themeController.isDarkMode.value?Colors.white:Primary.primary,
                          strokeWidth: 2,
                          padding: EdgeInsets.all(16),
                          strokeCap: BorderType.StrokeCap.round,
                        ),
                        // borderType: BorderType.RRect,
                        // radius: Radius.circular(16),
                        // dashPattern: [6, 4],
                        child: Container(
                          height: 180,
                          width: double.infinity,
                          alignment: Alignment.center,
                          child: cont.base64ImageReceipt.isNotEmpty
                              ? Image.memory(
                                  base64Decode(cont.base64ImageReceipt),
                                )
                              : Icon(Icons.cloud_upload_rounded, size: 48,color:  themeController.isDarkMode.value?Colors.white:Primary.primary),
                        ),
                      ),
                    ),

                    gapH20,

                    ElevatedButton(
                      onPressed: cont.base64ImageReceipt.isEmpty
                          ? null
                          : () => controller.uploadReceipt(task.id),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 55),
                        backgroundColor: Primary.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        "upload_receipt_image".tr,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    gapH32,
                    Text(
                      "receipt_details".tr,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),

                    infoRow("company".tr, task.companyName),
                    infoRow("salary".tr, '${task.salary} ${'sar'.tr}'),
                    infoRow(
                      "date".tr,
                      DateFormat('dd-MM-yyyy').format(DateTime.timestamp()),
                    ),
                    infoRow("type".tr, task.taskType.tr),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title), Text(value)],
      ),
    );
  }
}
