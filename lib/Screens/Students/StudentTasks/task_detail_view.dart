import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/const/Sizes.dart';
import '../../../const/colors.dart';
import '../../../const/functions.dart';
import '../../../models/task_model.dart';
import '../../../controllers/task_controller.dart';

class TaskDetailsScreen extends StatelessWidget {
  final TaskModel task;
  final TasksController tasksC = Get.find<TasksController>();

  TaskDetailsScreen({super.key, required this.task});




  @override
  Widget build(BuildContext context) {
    final Color primaryAppColor = Primary.primary;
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
                  'task_details'.tr,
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
          gapH32,

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Text(
                        task.taskType.tr,
                        style: TextStyle(
                            fontSize: 14,
                            color: primaryAppColor,
                            fontWeight: FontWeight.w500),
                      ),
                      const Text(
                        ' • ',
                        style: TextStyle(color: Colors.green, fontSize: 14),
                      ),
                      Text(
                        task.mode.tr,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  Text(
                    '${'duration'.tr}: ${task.durationValue.toStringAsFixed(0)} ${'hours'.tr} • ${'salary'.tr}: ${task.salary.toStringAsFixed(0)} ${'sar'.tr}', // ✅ 'sar' يجب أن تكون مفتاح ترجمة
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 15),

                  if (task.description.isNotEmpty)
                    Text(
                      task.description.split('.').first,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  const SizedBox(height: 30),
                  Text(
                    'task_description_label'.tr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    task.description ,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                    textAlign: TextAlign.justify, // لجعل النص متساوياً على الجانبين
                  ),
                  const SizedBox(height: 30),

                  Text(
                    'label_required_skills'.tr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: task.skills.map((s) =>  Text('[$s] ', style: TextStyle(color: primaryAppColor))).toList(),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'company_name'.tr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    task.companyName ,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          box.read('user')['type']=='student'?Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryAppColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
              ),
              onPressed: () async {
                if(task.status=='in_progress'){
                  try {
                    await tasksC.markAsDone(task.id);
                    Get.bottomSheet(
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          width: Get.width,
                          height: Get.height * 0.75,
                          decoration: BoxDecoration(
                            color: Primary.moss,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20)),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(Icons.check_circle_outline,
                                        color: Colors.white, size: 120),
                                    const SizedBox(height: 20),
                                    Text(
                                      'specified_as_completed'.tr,
                                      style: const TextStyle(fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 15,
                                left: 15,
                                child: GestureDetector(
                                  onTap: () => Get.back(),
                                  child: const Icon(Icons.close, size: 30,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      isScrollControlled: true,
                    );
                  } catch (e) {
                    Get.snackbar(
                      'error'.tr,
                      e.toString(),
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  }
                }else{
                  try {
                    await tasksC.applyForTask(task.id);
                    Get.back();

                    Get.bottomSheet(
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          width: Get.width,
                          height: Get.height * 0.75,
                          decoration: BoxDecoration(
                            color: Primary.moss,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20)),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(Icons.check_circle_outline,
                                        color: Colors.white, size: 120),
                                    const SizedBox(height: 20),
                                    Text(
                                      'message_task_added_successfully'.tr,
                                      style: const TextStyle(fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 15,
                                left: 15,
                                child: GestureDetector(
                                  onTap: () => Get.back(),
                                  child: const Icon(Icons.close, size: 30,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      isScrollControlled: true,
                    );
                  } catch (e) {
                    Get.snackbar(
                      'error'.tr,
                      e.toString(),
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  }
                }
              },
              child: Text(task.status=='in_progress'?'specify_as_completed'.tr:'apply'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ):SizedBox.shrink(),
          gapH40
        ],
      ),
    );
  }
}