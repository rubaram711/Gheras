import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nomou/Screens/Company/Tasks/show_employees.dart';
import 'package:nomou/Screens/Company/receipts_screen.dart';
import 'package:nomou/Screens/Company/upload_receipt_image.dart';
import 'package:nomou/Screens/Students/StudentTasks/task_detail_view.dart';
import 'package:nomou/Widgets/reusable_notification_card.dart';
import 'package:nomou/const/Sizes.dart';
import '../../controllers/home_controller.dart';
import '../../Widgets/reusable_state_card.dart';
import '../../const/colors.dart';
import '../../controllers/task_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import 'Tasks/create_task_view.dart';
import 'Tasks/task_card.dart';

class CompanyHomeScreen extends StatefulWidget {
  const CompanyHomeScreen({super.key});

  @override
  State<CompanyHomeScreen> createState() => _CompanyHomeScreenState();
}

class _CompanyHomeScreenState extends State<CompanyHomeScreen> {
  TasksController tasksController=Get.find();
  @override
  void initState() {
   tasksController.startListener();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final themeCtrl = Get.find<ThemeController>();
    final localeCtrl = Get.find<LocaleController>();
    final homeController = Get.find<HomeController>();
    final Color activeColor = Get.isDarkMode ? Primary.primary : Primary.moss;
    final Color inactiveColor = Get.isDarkMode
        ? Colors.white70
        : Colors.black54;
    final box = GetStorage();
    final user = box.read('user');
    var userPhoto= user['photo']??'';
    final List<String> tabs = [
      'ongoingTasks'.tr,
      'requiredTasks'.tr,
      'employees'.tr,
      'completedTasks'.tr,
    ];
    final List<Widget> tabsContent = [
      OngoingTasks(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      RequiredTasks(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      EmployeesScreen(),
      CompletedTasks(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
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
                height: 180,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Get.theme.primaryColor.withAlpha(
                        (0.1 * 255).toInt(),
                      ),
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
                padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.grey,
                          backgroundImage: userPhoto != null && userPhoto!=''
                          // ? MemoryImage(base64Decode(userPhoto!))
                              ? MemoryImage(base64Decode(userPhoto))
                              : null,
                          child:userPhoto == null || userPhoto.isEmpty
                              ? Icon(
                            Icons.person_outline,
                            size: 50,
                            color: Get.theme.primaryColor,
                          )
                              : null,
                        ),
                        gapW10,
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'welcomeBack'.tr,
                              style: TextStyle(
                                color: Get.theme.textTheme.bodyMedium!.color,
                                fontSize: 24,
                              ),
                            ),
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
                            gapH4,
                          ],
                        ),
                      ],
                    ),
                    // Row(
                    //   children: [
                    //     ReusableAppBarCard(icon: Icons.notifications),
                    //     // gapW6,
                    //     // ReusableAppBarCard(icon: Icons.show_chart_rounded),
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
                          homeController.selectedIndex.value == index;
                      return Expanded(
                        child: InkWell(
                          onTap: () {
                            homeController.selectedIndex.value = index;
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
                                    fontSize: 14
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
                  child: tabsContent[homeController.selectedIndex.value],
                ),
              ),
              gapH40
            ],
          ),
        ),
      ),
    );
  }
}

class OngoingTasks extends StatelessWidget {
  const OngoingTasks({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    TasksController tasksController = Get.find();
    final employees = tasksController.getEmployees();
    return SingleChildScrollView(
      child: Column(
        children: [
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.4,
            children: [
              ReusableStatCard(
                icon: Icons.check_circle,
                title: 'operationalOngoingTasks'.tr,
                value:tasksController.ongoingTasks.length,
              ),
              ReusableStatCard(
                icon: Icons.archive,
                title: 'requiredTasks'.tr,
                value: tasksController.requiredTasks.length,
              ),
              ReusableStatCard(
                icon: Icons.person_outline,
                title: 'activeEmployees'.tr,
                value: employees.length,
              ),
              ReusableStatCard(
                icon: Icons.lock,
                title: 'completedTasks'.tr,
                value: tasksController.completedTasks.length,
              ),
            ],
          ),
          gapH32,
          Row(
            children: [
              Text(
                'operationalOngoingTasks'.tr,
                style: TextStyle(
                  color: Get.theme.textTheme.bodyMedium!.color,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 400,
            child:  CompanyTasksByStatusScreen(status: 'in_progress')
          ),

        ],
      ),
    );
  }
}

// class Employees extends StatelessWidget {
//   const Employees({
//     super.key,
//     required this.themeCtrl,
//     required this.localeCtrl,
//   });
//   final ThemeController themeCtrl;
//   final LocaleController localeCtrl;
//   @override
//   Widget build(BuildContext context) {
//     HomeController homeController = Get.find();
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         homeController.interviewsList.isEmpty
//             ? Column(
//           children: [
//             Image.asset(themeCtrl.isDarkMode.value?'assets/images/dark_no_interviews.png':'assets/images/no_interviews.png'),
//             gapH10,
//             Text('no_interviews_scheduled'.tr),
//           ],
//         )
//             : Column(),
//       ],
//     );
//   }
// }

class RequiredTasks extends StatelessWidget {
  const RequiredTasks({super.key, required this.themeCtrl, required this.localeCtrl});
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    TasksController tasksController = Get.find();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IconButton(
              onPressed: (){
                Get.to(()=>AddTaskScreen());
              },
              icon: Icon(Icons.archive,size: 35,color: Primary.primary,),
            )
          ],),
        tasksController.requiredTasks.isEmpty
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('no_tasks'.tr),
          ],
        )
            : Column(
          children: [
            SizedBox(
                height: Get.height*0.5,
                child: CompanyTasksByStatusScreen(status: 'required'))
          ],
        ),
      ],
    );
  }
}

class CompletedTasks extends StatelessWidget {
  const CompletedTasks({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    TasksController tasksController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Text(
            //   'finished_tasks'.tr,
            //   style: TextStyle(
            //     color: Get.theme.textTheme.bodyMedium!.color,
            //     fontSize: 24,
            //   ),
            // ),
            IconButton(
              onPressed: (){
                Get.to(()=>ReceiptsScreen());
              },
              icon: Icon(Icons.receipt_long,size: 35,color: Primary.primary,),
            )
          ],
        ),
        // gapH10,
        tasksController.completedTasks.isEmpty
            ?
            Center(child: Text('no_tasks'.tr))
            : Column(
          children: [
            SizedBox(
                height: Get.height*0.5,
                child: CompanyTasksByStatusScreen(status: 'done'))
          ],
        ),
      ],
    );
  }
}





class CompanyTasksByStatusScreen extends StatelessWidget {
  final TasksController tasksC = Get.find<TasksController>();
  final String status; // open, in_progress, done


  CompanyTasksByStatusScreen({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return  Obx(() {
        return ListView.builder(
          itemCount:status=='open'
              ? tasksC.availableTasks.length
              :status=='in_progress'
              ? tasksC.ongoingTasks.length
              : status=='required'
              ? tasksC.requiredTasks.length
              :tasksC.completedTasks.length,
          itemBuilder: (context, index) {
            final task = status=='open'
                ? tasksC.availableTasks[index]
                :status=='in_progress'
                ? tasksC.ongoingTasks[index]
                : status=='required'
                ? tasksC.requiredTasks[index]
                :tasksC.completedTasks[index];
            return TaskCard(
              onAttachDetails: (){
                if(status=='done' && (task.receiptBase64 ==null || task.receiptBase64!.isEmpty)){
                  Get.to(()=>UploadReceiptView(task: task,));
                }else if(status=='done'&& (task.receiptBase64 !=null && task.receiptBase64!.isNotEmpty))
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
                                base64Decode(task.receiptBase64??''),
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
                else{
                  Get.to(()=>TaskDetailsScreen(task: task));
                }
              },
                title: task.title,
                status: status,
                executor: task.studentName??'',
                cost: task.salary.toString(),
                description: task.description,
                duration: '${task.durationValue} ${'hours'.tr}',
                requiredOutput: task.skills.join(', '));
          },
        );
      });
  }
}





