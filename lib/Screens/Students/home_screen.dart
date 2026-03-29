import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nomou/Screens/Students/StudentTasks/task_detail_view.dart';
import 'package:nomou/Widgets/reusable_notification_card.dart';
import 'package:nomou/const/Sizes.dart';
import 'package:nomou/controllers/task_controller.dart';
import '../../Widgets/add_photo_circle.dart';
import '../../const/functions.dart';
import '../../controllers/home_controller.dart';
import '../../Widgets/reusable_state_card.dart';
import '../../Widgets/reusable_white_card.dart';
import '../../const/colors.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/locale_controller.dart';
import 'StudentTasks/student_task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TasksController tasksController = Get.find();
  HomeController homeController = Get.find();
  @override
  void initState() {
    homeController.selectedIndex.value=0;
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
    var userPhoto = user['photo'] ?? '';
    final List<String> tabs = [
      'tab_tasks'.tr,
      // 'tab_offers'.tr,
      // 'tab_interviews'.tr,
      'tab_finished_requests'.tr,
    ];
    final List<Widget> tabsContent = [
      TasksCard(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      // Offers(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      // Interviews(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
      FinishedRequests(themeCtrl: themeCtrl, localeCtrl: localeCtrl),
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
                      color: Get.isDarkMode ? Colors.black : Others.borderColor,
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
                          backgroundImage: userPhoto != null && userPhoto != ''
                              // ? MemoryImage(base64Decode(userPhoto!))
                              ? MemoryImage(base64Decode(userPhoto))
                              : null,
                          child: userPhoto == null || userPhoto.isEmpty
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
                    Row(
                      children: [
                        ReusableAppBarCard(icon: Icons.notifications),
                        // gapW6,
                        // ReusableAppBarCard(icon: Icons.show_chart_rounded),
                      ],
                    ),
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
            ],
          ),
        ),
      ),
    );
  }
}

class TasksCard extends StatelessWidget {
  const TasksCard({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    TasksController tasksController = Get.find();
    return SingleChildScrollView(
      child: Column(
        children: [
          Obx(() => GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.4,
            children: [
              // ReusableStatCard(
              //   icon: Icons.calendar_today_outlined,
              //   title: 'interviews_count_label'.tr,
              //   value: 2,
              // ),
              ReusableStatCard(
                icon: Icons.person_outline,
                title: 'applied_tasks_label'.tr,
                value:tasksController.myInProgress.isEmpty?0: tasksController.myInProgress.length,
              ),
              ReusableStatCard(
                icon: Icons.lock_outline,
                title: 'finished_requests_label'.tr,
                value:tasksController.myCompleted.isEmpty?0: tasksController.myCompleted.length,
              ),
              // ReusableStatCard(
              //   icon: Icons.work_outline,
              //   title: 'job_offers_count_label'.tr,
              //   value: 1,
              // ),
            ],
          ),),
          // gapH10,
          // مثال داخل ListView/Grid
          SizedBox(
            height: 400,
            child: SizedBox(
              height: 600,
              child: CompanyTasksByStatusScreen(status: 'in_progress'),
            ),
          ),
        ],
      ),
    );
  }
}

class Interviews extends StatelessWidget {
  const Interviews({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        homeController.interviewsList.isEmpty
            ? Column(
                children: [
                  Image.asset(
                    themeCtrl.isDarkMode.value
                        ? 'assets/images/dark_no_interviews.png'
                        : 'assets/images/no_interviews.png',
                  ),
                  gapH10,
                  Text('no_interviews_scheduled'.tr),
                ],
              )
            : Column(),
      ],
    );
  }
}

class Offers extends StatelessWidget {
  const Offers({super.key, required this.themeCtrl, required this.localeCtrl});
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find();
    return Column(
      children: [
        homeController.interviewsList.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    themeCtrl.isDarkMode.value
                        ? 'assets/images/dark_no_offers.png'
                        : 'assets/images/no_offers.png',
                  ),
                  gapH10,
                  Text('no_offers_scheduled'.tr),
                ],
              )
            : Column(),
      ],
    );
  }
}

class FinishedRequests extends StatelessWidget {
  const FinishedRequests({
    super.key,
    required this.themeCtrl,
    required this.localeCtrl,
  });
  final ThemeController themeCtrl;
  final LocaleController localeCtrl;
  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gapH32,
        Row(
          children: [
            Text(
              'finished_tasks'.tr,
              style: TextStyle(
                color: Get.theme.textTheme.bodyMedium!.color,
                fontSize: 24,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 600,
          child: CompanyTasksByStatusScreen(status: 'done'),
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
    return Obx(() {
      return ListView.builder(
        itemCount: status == 'in_progress'
            ? tasksC.myInProgress.length
            : status == 'required'
            ? tasksC.myRequired.length
            : tasksC.myCompleted.length,
        itemBuilder: (context, index) {
          final task = status == 'in_progress'
              ? tasksC.myInProgress[index]
              : status == 'required'
              ? tasksC.myRequired[index]
              : tasksC.myCompleted[index];
          return InkWell(
            onTap: (){
              if(status == 'in_progress'){
                Get.to(()=>TaskDetailsScreen(task: task));
              }
              // else if(task.receiptBase64!=null && task.receiptBase64!.isNotEmpty){
              //     showDialog(
              //       context: context,
              //       barrierDismissible: true,
              //       builder: (_) => Dialog(
              //         backgroundColor: Colors.transparent,
              //         insetPadding: EdgeInsets.all(20),
              //         child: Stack(
              //           alignment: Alignment.topRight,
              //           children:
              //           [
              //             Container(
              //               // padding: EdgeInsets.all(10),
              //               decoration: BoxDecoration(
              //                 color: Colors.black.withOpacity(0.9),
              //                 borderRadius: BorderRadius.circular(12),
              //               ),
              //               child: InteractiveViewer(
              //                 child: Image.memory(
              //                   base64Decode(task.receiptBase64??''),
              //                   fit: BoxFit.contain,
              //                 ),
              //               ),
              //             ),
              //
              //             // زر الإغلاق
              //             Positioned(
              //               top: 10,
              //               right: 10,
              //               child: GestureDetector(
              //                 onTap: () => Navigator.pop(context),
              //                 child: Container(
              //                   padding: EdgeInsets.all(6),
              //                   decoration: BoxDecoration(
              //                     color: Colors.black,
              //                     shape: BoxShape.circle,
              //                   ),
              //                   child: Icon(Icons.close, size: 20, color: Colors.white),
              //                 ),
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              // }
            },
            child: ReusableWhiteCard(
              title: task.title,
              subtitle: status.tr,
              date: formatTimestampToCustomString(task.createdAt),
              leadingText: status == 'in_progress'
                  ? 'applied_for'.tr
                  : 'finished'.tr,
              trailingWidget: task.receiptBase64!=null && task.receiptBase64!.isNotEmpty
                  ?IconButton(onPressed: (){
                TasksController tasksC = Get.find<TasksController>();
                tasksC.markReceiptAsSeen(task.id);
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
              }, icon: Icon(Icons.receipt_long_outlined,color:task.receiptStatus == "seen" ? Colors.green : Colors.orange))
                  :null,
            ),
          );
          // return StdTaskCard(task: task, onApply: (){});
        },
      );
    });
  }


}
