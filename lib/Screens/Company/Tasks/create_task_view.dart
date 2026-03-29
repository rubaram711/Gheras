import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import '../../../const/constants.dart';
import '../../../const/functions.dart';
import '../../../controllers/task_controller.dart';
import '../../../models/task_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TasksController tasksC = Get.find<TasksController>();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController titleC = TextEditingController();
  final TextEditingController descriptionC = TextEditingController();
  final TextEditingController salaryC = TextEditingController();
  final TextEditingController durationValueC = TextEditingController();
  final TextEditingController skillC = TextEditingController();

  String durationUnit = "hours";
  String selectedTaskType = "design";
  String mode = "remote";

  final RxList<String> skills = <String>[].obs;

  final modeKeys = ["remote", "onsite"];

  // Helper function to get consistent InputDecoration
  InputDecoration _buildInputDecoration(String labelText, {String? hintText}) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8), // Rounded corners
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Get.theme.primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 140,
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
            padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    gapW40,
                    Text(
                      'button_add_task'.tr,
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
          gapH20,
          Expanded(
            // height: Get.height-160,
            // padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gapH10,
                    TextFormField(
                      controller: titleC,
                      decoration: _buildInputDecoration(
                        "label_task_title".tr,
                        hintText: "placeholder_enter_title".tr,
                      ),
                      validator: (v) => v!.isEmpty ? "placeholder_enter_title".tr : null,
                    ),
                    
                    const SizedBox(height: 16), // Increased spacing
                    
                    TextFormField(
                      controller: descriptionC,
                      decoration: _buildInputDecoration(
                        "placeholder_enter_description".tr,
                      ),
                      maxLines: 5,
                      validator: (v) => v!.isEmpty ? "placeholder_enter_description".tr : null,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    DropdownButtonFormField<String>(
                      value: selectedTaskType,
                      decoration: _buildInputDecoration("label_task_type".tr),
                      items: taskTypeKeys.map((key) {
                        return DropdownMenuItem(
                          value: key,
                          child: Text(key.tr),
                        );
                      }).toList(),
                      onChanged: (v) => setState(() => selectedTaskType = v!),
                      validator: (v) => v == null ? "required_filed".tr : null,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: durationValueC,
                            keyboardType: TextInputType.number,
                            decoration: _buildInputDecoration(
                              "duration".tr,
                            ),
                            validator: (v) => v!.isEmpty ? "required_filed".tr : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12.0), // Align with text field's content
                          child: Text('hours'.tr, style: Get.textTheme.titleMedium),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    TextFormField(
                      controller: salaryC,
                      keyboardType: TextInputType.number,
                      decoration: _buildInputDecoration(
                        "label_salary_sar".tr,
                      ),
                      validator: (v) => v!.isEmpty ? "placeholder_enter_salary".tr : null,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Text("label_required_skills".tr, style: Get.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: skillC,
                            decoration: InputDecoration(
                              hintText: "button_add_skill".tr,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Get.theme.primaryColor, width: 2),
                              ),
                              contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Get.theme.primaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.add, color: Colors.white),
                            onPressed: () {
                              if (skillC.text.trim().isNotEmpty) {
                                skills.add(skillC.text.trim());
                                skillC.clear();
                              }
                            },
                          ),
                        )
                      ],
                    ),
                    Obx(() => Wrap(
                      spacing: 6,
                      children: skills.map((s) => Chip(label: Text(s), onDeleted: () => skills.remove(s))).toList(),
                    )),
                    const SizedBox(height: 16),
                    
                    DropdownButtonFormField<String>(
                      value: mode,
                      decoration: _buildInputDecoration("label_work_mode".tr),
                      items: modeKeys.map((key) {
                        final translationKey = key;
                        return DropdownMenuItem(
                          value: key,
                          child: Text(translationKey.tr),
                        );
                      }).toList(),
                      onChanged: (v) => setState(() => mode = v!),
                      validator: (v) => v == null ? "required_filed".tr : null,
                    ),
                    
                    const SizedBox(height: 30),
                    
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50), // Make button wider and taller
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Get.theme.primaryColor, // Use theme primary color
                        foregroundColor: Colors.white, // Text color
                        textStyle: Get.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      child: Text("button_add_task".tr),
                      onPressed: () async {
                        print(' tasksC.userId++++++++++++ ${tasksC.userId}');
                        if (_formKey.currentState!.validate()) {
                          await tasksC.createTask(
                            TaskModel(
                              id: '',
                              title: titleC.text,
                              description: descriptionC.text,
                              salary: double.parse(salaryC.text),
                              durationValue: int.parse(durationValueC.text),
                              durationUnit: durationUnit,
                              taskType: selectedTaskType,
                              mode: mode,
                              skills: skills.toList(),
                              status: "required",
                              companyId: tasksC.userId,
                              companyName:  box.read('user')['name'],
                              createdAt: Timestamp.fromDate(DateTime.now())
                            ),
                          );
                          Get.back();
                          Get.snackbar("success".tr, "${"message_task_added_successfully".tr} ✅",
                              backgroundColor: Colors.green, colorText: Colors.white);
                        }
                      },
                    ),
                    gapH40
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}