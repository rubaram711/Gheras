import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/controllers/home_controller.dart';
import '../Chats/chats_list_screen.dart';
import 'company_home.dart';
import 'company_profile_screen.dart';






class MainCompanyScreen extends StatefulWidget {
  const MainCompanyScreen({super.key});

  @override
  State<MainCompanyScreen> createState() => _MainCompanyScreenState();
}

class _MainCompanyScreenState extends State<MainCompanyScreen> {
  int _currentIndex = 0;
  final List<Widget> _tabs = [
    const CompanyHomeScreen(),
    ChatListScreen(),
    const CompanyProfileScreen(),
  ];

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
            BottomNavigationBarItem(icon: Icon(Icons.message), label: 'messages'.tr),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'.tr),
          ],
        ),
      ),
    );
  }
}