import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import '../../../models/task_model.dart';

class StdTaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onApply;

  const StdTaskCard({super.key, required this.task, required this.onApply});


  static final Color primaryAppColor = Primary.primary;


  IconData _getTaskIcon(String? taskType) {
    taskType = taskType?.toLowerCase() ?? 'general';
    switch (taskType) {
      case 'تصميم':
      case 'design':
        return Icons.edit;
      case 'برمجة':
      case 'development':
        return Icons.code;
      case 'كتابة':
      case 'writing':
        return Icons.edit_note;
      case 'تسويق':
      case 'marketing':
        return Icons.bar_chart;
      default:
        return Icons.work;
    }
  }


  @override
  Widget build(BuildContext context) {
    final IconData taskIcon = _getTaskIcon(task.taskType);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: primaryAppColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  taskIcon,
                  size: 28,
                ),
              ),
            ),
          ),

          gapW6,
          Container(
            height: 80,
            width: 1,
            color: Others.divider,
          ),

          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    Text(
                      task.taskType.tr ,
                      style:  TextStyle(
                        fontSize: 13,
                        color: primaryAppColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Text(
                      ' • ',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Text(
                      task.mode.tr,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  '${'duration'.tr}: ${task.durationValue.toStringAsFixed(0)} ${task.durationUnit.tr} • ${'salary'.tr}: ${task.salary.toStringAsFixed(0) } ${'sar'.tr} ',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          GestureDetector(
            onTap: onApply,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: primaryAppColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Icon(Icons.send, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'apply'.tr,
                    style: TextStyle(
                      color: primaryAppColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}