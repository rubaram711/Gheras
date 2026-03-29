import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nomou/Screens/Company/Tasks/employee_card.dart';
import 'package:nomou/const/colors.dart';
import '../../../LocalNotification/notifications_services.dart';
import '../../../const/Sizes.dart';
import '../../../models/task_model.dart';
import '../../../models/user_model.dart';
import '../../../controllers/task_controller.dart';

class EmployeesScreen extends StatelessWidget {
  final TasksController tasksC = Get.find<TasksController>();

  EmployeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {
                Get.to(() => PendingApplicationsScreen());
              },
              icon: Icon(
                Icons.person_outline,
                size: 35,
                color: Primary.primary,
              ),
            ),
          ],
        ),
        Obx(() {
          final employees = tasksC.getEmployees();
          if (employees.isEmpty) return Center(child: Text('no_employees_yet'.tr));

          return SizedBox(
            height: Get.height * 0.5,
            child: ListView.builder(
              itemCount: employees.length,
              itemBuilder: (context, index) {
                final emp = employees[index];
                final task = emp['task'] as TaskModel;
                final studentId = emp['studentId'] as String;

                return FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('Users')
                      .doc(studentId)
                      .get(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return ListTile(title: Text('Loading...'));
                    }

                    final data = snapshot.data!.data() as Map<String, dynamic>;
                    final student = UserModel.fromJson(data);
                    final photoBase64 = student.photo ?? '';
                    final cvBase64 =
                        student.cvBase64 ?? ''; // CV stored as photo for now

                    return EmployeeCard(
                      title: task.title,
                      status: '',
                      executor: student.name ?? '',
                      cost: task.salary.toString(),
                      description: task.description,
                      duration: '${task.durationValue} ${'hours'.tr}',
                      requiredOutput: task.skills.join(', '),
                      photoBase64: photoBase64,
                      cvBase64: cvBase64,
                      onAttachDetails: () {
                        if (cvBase64.isNotEmpty) {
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
                                        base64Decode(cvBase64),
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
                    );

                    //   Card(
                    //   margin: const EdgeInsets.all(8),
                    //   child: ListTile(
                    //     title: Text(student.name),
                    //     subtitle: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text('Task: ${task.title}'),
                    //         Text('Description: ${task.description}'),
                    //         Text('Salary: \$${task.salary}'),
                    //       ],
                    //     ),
                    //     trailing: Column(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         photoBase64.isNotEmpty
                    //             ? CircleAvatar(
                    //           radius: 25,
                    //           backgroundImage: MemoryImage(base64Decode(photoBase64)),
                    //         )
                    //             : CircleAvatar(radius: 25, child: Icon(Icons.person)),
                    //         const SizedBox(height: 5),
                    //         IconButton(
                    //           icon: Icon(Icons.picture_as_pdf),
                    //           onPressed: () {
                    //             if (cvBase64.isNotEmpty) {
                    //               showDialog(
                    //                 context: context,
                    //                 builder: (_) => Dialog(
                    //                   child: InteractiveViewer(
                    //                     child: Image.memory(base64Decode(cvBase64)),
                    //                   ),
                    //                 ),
                    //               );
                    //             }
                    //           },
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // );
                  },
                );
              },
            ),
          );
        }),
      ],
    );
  }
}

class PendingApplicationsScreen extends StatelessWidget {
  final TasksController tasksC = Get.find<TasksController>();

  PendingApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('applications')
            .where('companyId', isEqualTo: tasksC.userId)
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final apps = snapshot.data!.docs;
          // if (apps.isEmpty) {
          //   return Center(child: Text('No pending applications'));
          // }

          return Column(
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
                          'pending_applications'.tr,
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
              apps.isEmpty? Center(child: Text('no_pending_applications'.tr)): Expanded(
                child: ListView.builder(
                  itemCount: apps.length,
                  itemBuilder: (context, index) {
                    final appData = apps[index].data() as Map<String, dynamic>;
                    final taskId = appData['taskId'] as String;
                    final studentId = appData['studentId'] as String;
                    final studentName = appData['studentName']??'' as String;

                    return FutureBuilder<List<DocumentSnapshot>>(
                      future: Future.wait([
                        FirebaseFirestore.instance
                            .collection('Users')
                            .doc(studentId)
                            .get(),
                        FirebaseFirestore.instance
                            .collection('tasks')
                            .doc(taskId)
                            .get(),
                      ]),
                      builder: (context, snap) {
                        if (!snap.hasData) return ListTile(title: Text('Loading...'));

                        final studentData =
                            snap.data![0].data() as Map<String, dynamic>;
                        final taskData = snap.data![1].data() as Map<String, dynamic>;

                        final student = UserModel.fromJson(studentData);
                        final photoBase64 = student.photo ?? '';
                        final cvBase64 = student.cvBase64 ?? ''; // CV stored as photo
                        final taskTitle = taskData['title'] ?? '';

                        return StudentApplicationContainer(
                            student: student,
                            taskTitle: taskTitle,
                            photoBase64: photoBase64,
                            cvBase64: cvBase64,
                            tasksC: tasksC,
                            taskId: taskId,
                            apps: apps,
                            index: index);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}





class StudentApplicationContainer extends StatelessWidget {
  final dynamic student; // Using dynamic for flexibility based on your previous code
  final String taskTitle;
  final String photoBase64;
  final String cvBase64;
  final TasksController tasksC;
  final String taskId;
  final List<dynamic> apps;
  final int index;

  const StudentApplicationContainer({
    super.key,
    required this.student,
    required this.taskTitle,
    required this.photoBase64,
    required this.cvBase64,
    required this.tasksC,
    required this.taskId,
    required this.apps,
    required this.index,
  });


  // Helper method for the button logic (Accept)
  Future<void> _acceptStudent(String studentId, String studentName) async {
    await tasksC.acceptStudent(
      apps[index].id,
      taskId,
      taskTitle,
      studentId,
      studentName,
    );

    Get.snackbar(
      'Accepted'.tr,
      '${student.name} ${'accepted'.tr}',
      backgroundColor: Colors.green.shade100,
    );
  }

  // Helper method for the button logic (Reject)
  Future<void> _rejectStudent(String studentId, String studentName) async {
    await tasksC.rejectStudent(
      apps[index].id,
      taskId,
      taskTitle,
      studentId,
      studentName,
    );
    Get.snackbar(
      'Rejected'.tr,
      '${student.name} ${'rejected'.tr}',
      backgroundColor: Colors.red.shade100,
    );
  }

  // Helper method to show the CV dialog
  void _showCvDialog(BuildContext context) {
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
                  base64Decode(cvBase64),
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

  @override
  Widget build(BuildContext context) {
    // Note: Assuming 'student' object has 'uid' and 'name' properties
    final String studentId = student.uid;
    final String studentName = student.name;
    final String appId = apps[index].id;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  photoBase64.isNotEmpty
                      ? CircleAvatar(
                    radius: 28,
                    backgroundImage: MemoryImage(
                      base64Decode(photoBase64),
                    ),
                  )
                      : const CircleAvatar(
                    radius: 28,
                    child: Icon(Icons.person, size: 30),
                  ),
                ],
              ),

              // ب. معلومات الطالب وعنوان المهمة
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name,
                        style: Get.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${'applied_for'.tr}: $taskTitle',
                        style: Get.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),

              // ج. مساحة فارغة أو أي شيء آخر (لم يكن هناك شيء هنا في التصميم السابق)
              const SizedBox(width: 5),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, thickness: 1), // فاصل بين المعلومات والإجراءات
          const SizedBox(height: 8),

          // --- 2. القسم السفلي: الأزرار (Accept, Reject, Show CV) ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // زر القبول (Accept)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _acceptStudent(studentId, studentName),
                  icon: const Icon(Icons.check, size: 20),
                  label: Text('Accept'.tr),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Primary.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              // زر الرفض (Reject)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _rejectStudent(studentId, studentName),
                  icon: const Icon(Icons.close, size: 20),
                  label: Text('Reject'.tr),
                  style: ElevatedButton.styleFrom(
                    // backgroundColor: Colors.red,
                    foregroundColor: Colors.red,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),side: BorderSide(color: Colors.red)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),

              // زر عرض السيرة الذاتية (Show CV)
              if (cvBase64.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: IconButton(
                    onPressed: () => _showCvDialog(context),
                    icon: Icon(Icons.file_present, color: Get.theme.primaryColor, size: 30),
                    tooltip: 'show_cv'.tr,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}