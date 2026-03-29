import 'package:flutter/material.dart';
import 'package:nomou/const/Sizes.dart';

import '../const/colors.dart';

class ReusableStatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final int value;
  final VoidCallback? onTap;

  const ReusableStatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: Primary.sand,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color:Others.iconColor, size: 28),
            gapH2,
            Text(
              value.toString(),
              style: TextStyle(
                color: Others.secondaryTexts,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            gapH2,
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color:Others.secondaryTexts,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
