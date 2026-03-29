import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Students/StudentTasks/student_task_card.dart';
import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import '../../../const/constants.dart';
import '../../../controllers/task_controller.dart';
import 'task_detail_view.dart';

class StudentTasksScreen extends StatelessWidget {
  final TasksController tasksC = Get.find<TasksController>();

  StudentTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final tasks = tasksC.filteredAvailableTasks;
        return Column(
          children: [
            Container(
              height: 200,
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
                        'tasks'.tr,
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.filter_alt),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (_) => TaskFilterBottomSheet(),
                            );
                          },
                        ),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "search...".tr,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12),
                            ),
                            onChanged: (value) {
                              tasksC.searchQuery.value = value;
                              tasksC.filterAvailableTasks();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // gapH10,
            Expanded(
              child: tasks.isEmpty
                  ? Center(child: Text('No tasks available'))
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return InkWell(
                          onTap: (){
                            Get.to(() => TaskDetailsScreen(task: task));
                          },
                          child: StdTaskCard(
                            task: task,
                            onApply: () async {
                              try {
                                await tasksC.applyForTask(task.id);
                                Get.bottomSheet(
                                  Directionality(
                                    textDirection: TextDirection.rtl,
                                    child: Container(
                                      width: Get.width,
                                      height: Get.height * 0.75,
                                      decoration: BoxDecoration(
                                        color: Primary.moss,
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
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
                                                Icon(Icons.check_circle_outline, color: Colors.white, size: 120),
                                                const SizedBox(height: 20),
                                                Text(
                                                  'message_task_added_successfully'.tr,
                                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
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
                                              child: const Icon(Icons.close, size: 30, color: Colors.white),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  isScrollControlled: true,
                                );
                              } catch (e) {
                                Get.snackbar('error'.tr, e.toString());
                              }
                            },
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
}

class TaskFilterBottomSheet extends StatelessWidget {
  final TasksController c = Get.find<TasksController>();

  final Map<String, int> durationOptions = {
    'short'.tr: 1,
    'medium'.tr: 2,
    'long'.tr: 3,
  };

  TaskFilterBottomSheet({super.key});

  InputDecoration _buildInputDecoration(String labelText, {String? hintText}) {
    return InputDecoration(
      // labelText: labelText,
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
    final Color primaryColor = Primary.primary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: Container(
                width: 40,
                height: 5,
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                  "filter".tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.close, color: Colors.grey),
                ),
              ],
            ),
            gapH28,

             Text("duration".tr, style: TextStyle(fontWeight: FontWeight.w600)),
            gapH10,
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: durationOptions.entries.map((entry) {
                  final isSelected =
                      c.selectedDurationValue.value == entry.value;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ChoiceChip(
                        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        label: Text(
                          entry.key,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: primaryColor,
                        backgroundColor: Colors.grey.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        onSelected: (selected) {
                          c.selectedDurationValue.value = isSelected
                              ? 0
                              : entry.value;
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            gapH28,

            Text(
              "label_task_type".tr,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            gapH10,
            //
            // Obx(
            //   () => Wrap(
            //     spacing: 10,
            //     runSpacing: 10,
            //     children: taskTypeKeys.map((type) {
            //       final isSelected = c.selectedTaskType.value == type;
            //       return ChoiceChip(
            //         padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            //         label: Text(
            //           type.tr,
            //           style: TextStyle(
            //             color: isSelected ? Colors.white : Colors.black,
            //             fontWeight: FontWeight.w600,
            //           ),
            //         ),
            //         selected: isSelected,
            //         selectedColor: primaryColor,
            //         backgroundColor: Colors.grey.shade200,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //         onSelected: (selected) {
            //           c.selectedTaskType.value = isSelected ? "" : type;
            //         },
            //       );
            //     }).toList(),
            //   ),
            // ),
            Obx(
                  () => DropdownButtonFormField<String>(
                value: c.selectedTaskType.value.isEmpty && taskTypeKeys.isNotEmpty
                    ? taskTypeKeys.first
                    : c.selectedTaskType.value,
                decoration: _buildInputDecoration("label_task_type".tr),
                items: taskTypeKeys.map((key) {
                  return DropdownMenuItem(
                    value: key,
                    child: Text(key.tr),
                  );
                }).toList(),
                onChanged: (v) {
                  if (v != null) {
                    c.selectedTaskType.value = v;
                  }
                },
              ),
            ),
            gapH28,


             Text(
              "determine_the_salary_range".tr,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            gapH10,
            Container(
              height: 40,
              color: Colors.grey.shade100,
              child: Center(
                child: Text(
                  "salary_graph".tr,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            Obx(
              () => RangeSlider(
                values: RangeValues(c.minSalary.value, c.maxSalary.value),
                min: 20,
                max: 2000,
                divisions: 40,
                labels: RangeLabels(
                  c.minSalary.value.toStringAsFixed(0),
                  c.maxSalary.value.toStringAsFixed(0),
                ),
                onChanged: (v) {
                  c.minSalary.value = v.start;
                  c.maxSalary.value = v.end;
                },
                activeColor: primaryColor,
              ),
            ),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "${c.minSalary.value.toStringAsFixed(0)} ${'sar'.tr} - ${c.maxSalary.value.toStringAsFixed(0)} ${'sar'.tr}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 30),


            Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      c.searchQuery.value = "";
                      c.minSalary.value = 20;
                      c.maxSalary.value = 2000;
                      c.selectedDurationValue.value = 0;
                      c.selectedMode.value = "";
                      c.selectedTaskType.value = "";
                      c.filterAvailableTasks();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: BorderSide(color: primaryColor),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text("reset".tr),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      c.filterAvailableTasks();
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text("apply".tr),
                  ),
                ),
              ],
            ),
            gapH48

          ],
        ),
      ),
    );
  }
}



