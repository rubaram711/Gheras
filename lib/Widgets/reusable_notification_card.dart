import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';

import '../Screens/notifications_screen.dart';
import '../const/colors.dart';
import '../const/functions.dart';

class ReusableAppBarCard extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData icon;
  const ReusableAppBarCard({
    super.key,
    this.onTap, required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: (){
        Get.to(()=> NotificationsPage());
      },
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: Primary.almond,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Icon(
          icon,
          color: Others.iconColor,
        ),
      ),
    );
  }
}
