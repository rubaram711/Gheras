import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Students/home_screen.dart';
import 'package:nomou/Screens/Students/student_profile_screen.dart';
import 'package:nomou/controllers/task_controller.dart';

import '../../const/functions.dart';
import '../Chats/chats_list_screen.dart';
import 'StudentTasks/student_tasks_view.dart';


class MainStdScreen extends StatefulWidget {
  const MainStdScreen({super.key});

  @override
  State<MainStdScreen> createState() => _MainStdScreenState();
}

class _MainStdScreenState extends State<MainStdScreen> {
  int _currentIndex = 0;
  final List<Widget> _tabs = [
    const HomeScreen(),
    StudentTasksScreen(),
    ChatListScreen(),
    const StudentProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    final uid = box.read('uid');
    if (uid != null) {
      Get.find<TasksController>().listenNotifications(uid);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Get.locale?.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: _tabs[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'.tr),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'tasks'.tr),
            BottomNavigationBarItem(icon: Icon(Icons.message), label: 'messages'.tr),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'.tr),
          ],
        ),
      ),
    );
  }
}


