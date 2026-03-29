import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/const/colors.dart';

import '../../../const/Sizes.dart';

var textsStyle=TextStyle(color: Colors.grey.shade600,fontSize: 14);


class EmployeeCard extends StatelessWidget {
  final String title;
  final String status;
  final String executor;
  final String cost;
  final String description;
  final String duration;
  final String requiredOutput;
  final String photoBase64;
  final String cvBase64;
  final VoidCallback? onAttachDetails;

  const EmployeeCard({
    super.key,
    required this.title,
    required this.status,
    required this.executor,
    required this.cost,
    required this.description,
    required this.duration,
    required this.requiredOutput,
    this.onAttachDetails,
    required this.photoBase64,
    required this.cvBase64,
  });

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
    // Keys
    const String executorKey = 'label_executor';
    const String costKey = 'label_cost';
    const String descriptionLabelKey = 'description_summary';
    const String showCvButtonKey = 'show_cv';
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // شفافية عالية للون الأسود
            blurRadius: 10.0, // نعومة الظل
            spreadRadius: 1.0, // انتشار بسيط
            offset: const Offset(0, 2), // إزاحة بسيطة للأسفل
          ),
        ],
      ),
      margin: const EdgeInsets.all(12),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 5),
              width: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  photoBase64.isNotEmpty
                      ? CircleAvatar(
                    radius: 25,
                    backgroundImage: MemoryImage(base64Decode(photoBase64)),
                  )
                      : CircleAvatar(radius: 25, child: Icon(Icons.person)),
                  gapH10,
                  Text(executor,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.black),),
                ],
              ),
            ),
            Container(margin:EdgeInsets.symmetric(vertical: 30,horizontal: 4),width: 1,color: Others.divider,),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    Text(
                      title,
                      style: Get.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          fontSize: 17
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),

                    // Executor & Cost
                    Wrap(
                      alignment: WrapAlignment.start,crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'inProgress'.tr,
                                style: textsStyle,
                              ),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.0),
                          child: Icon(Icons.circle, size: 4, color: Colors.green),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${costKey.tr}: ',
                                style: textsStyle,
                              ),
                              TextSpan(
                                text: cost,
                                style: textsStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Description
                    Text(
                      '${descriptionLabelKey.tr} $description',
                      style:TextStyle(color: Colors.grey.shade600,fontSize: 14),
                      textAlign:TextAlign.start,
                    ),
                    const SizedBox(height: 8),

                    Wrap(
                      alignment: WrapAlignment.start,crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${'duration'.tr}: ',
                                style: textsStyle,
                              ),
                              TextSpan(
                                text: duration,
                                style: textsStyle,
                              ),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.0),
                          child: Icon(Icons.circle, size: 4, color: Colors.green),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${'required'.tr}: ',
                                style: textsStyle,
                              ),
                              TextSpan(
                                text: requiredOutput,
                                style: textsStyle,
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                    const SizedBox(height: 15),

                    // Attach Details Button
                    GestureDetector(
                      onTap:()=> _showCvDialog(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Primary.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.file_present, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              showCvButtonKey.tr,
                              style: Get.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}