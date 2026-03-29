import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import '../../controllers/task_controller.dart';
import 'dart:convert';

class ReceiptsScreen extends StatelessWidget {
  final TasksController tasksC = Get.find<TasksController>();

  ReceiptsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        // فلترة المهام التي تحتوي على إيصال
        final receipts = tasksC.completedTasks
            .where((t) => t.receiptBase64 != null && t.receiptBase64!.isNotEmpty)
            .toList();


        return Column(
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
                    'receipts'.tr,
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
            receipts.isEmpty?Center(child: Text("no_receipts_found".tr)):
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: receipts.length,
                itemBuilder: (context, index) {
                  final task = receipts[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          spreadRadius: 2,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      leading:  Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: Primary.primary.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.receipt_long_outlined,)),
                      title: Text("${"receipt".tr} ${index + 1}",style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${"salary".tr}: ${task.salary}"),
                          if (task.receiptDate != null)
                            Text("${"date".tr}: ${task.receiptDate}"),
                          Text("${"status".tr}: ${task.receiptStatus}"),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete_outline,),
                        onPressed: () => _deleteReceipt(task.id),
                      ),
                      onTap: () => _showReceiptImage(task.receiptBase64,context),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  void _showReceiptImage(String? base64,context) {
    if (base64 == null || base64.isEmpty) return;
    {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) => Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(20),
          child: Stack(
            alignment: Alignment.topRight,
            children:
            [
              Container(
                height: Get.height*0.7,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InteractiveViewer(
                  child: Image.memory(
                    base64Decode(base64),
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
    // Get.dialog(
    //   Dialog(
    //     child: InteractiveViewer(
    //       child: Image.memory(
    //         base64Decode(base64),
    //         fit: BoxFit.contain,
    //       ),
    //     ),
    //   ),
    // );
  }

  void _deleteReceipt(String taskId) async {
    final confirm = await Get.defaultDialog<bool>(
      title: "confirm_delete".tr,
      middleText: "are_you_sure_delete_receipt".tr,
      textConfirm: "yes".tr,
      textCancel: "no".tr,
      onConfirm: () => Get.back(result: true),
      onCancel: () => Get.back(result: false),
    );

    if (confirm == true) {
      try {
        await tasksC.db.collection('tasks').doc(taskId).update({
          'receiptBase64': FieldValue.delete(),
          'receiptStatus': FieldValue.delete(),
          'receiptDate': FieldValue.delete(),
        });
        Get.snackbar("success".tr, "receipt_deleted_successfully".tr);
      } catch (e) {
        Get.snackbar("error".tr, e.toString());
      }
    }
  }
}
