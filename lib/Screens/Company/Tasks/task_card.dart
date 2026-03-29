import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/const/colors.dart';

var textsStyle=TextStyle(color: Colors.grey.shade600,fontSize: 14);


class TaskCard extends StatelessWidget {
  final String title;
  final String status;
  final String executor;
  final String cost;
  final String description;
  final String duration;
  final String requiredOutput;
  final VoidCallback? onAttachDetails;

  const TaskCard({
    super.key,
    required this.title,
    required this.status,
    required this.executor,
    required this.cost,
    required this.description,
    required this.duration,
    required this.requiredOutput,
    this.onAttachDetails,
  });


  @override
  Widget build(BuildContext context) {
    // Keys
    const String executorKey = 'label_executor';
    const String costKey = 'label_cost';
    const String descriptionLabelKey = 'description_summary';
    const String attachButtonKey = 'button_attach_details';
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
              child: Center(
                child: Text(
                  status=='open'
                      ?'open'.tr
                      :status=='in_progress'
                      ?'inProgress'.tr
                      : status=='required'
                      ? 'status_under_review'.tr
                      :'finished'.tr,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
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
                      children: executor.isEmpty?[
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
                      ]:  [
                         Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${executorKey.tr}: ',
                                style: textsStyle,
                              ),
                              TextSpan(
                                text: executor,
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
                      onTap: onAttachDetails,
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
                            Icon(Icons.attachment_outlined, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              status!='done' ?'show_task_details'.tr:attachButtonKey.tr,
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