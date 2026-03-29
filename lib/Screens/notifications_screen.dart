import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nomou/controllers/task_controller.dart';
import '../Widgets/reusable_white_card.dart';
import '../const/Sizes.dart';
import '../const/colors.dart';
import '../const/functions.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Notifications')
            .where('toUid', isEqualTo: box.read('uid'))
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final notifications = snapshot.data!.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return {
              'id':doc.id,
              'title': data['title'],
              'body': data['body'],
              'timestamp': data['timestamp'],
              'date': DateFormat('dd MMMM, yy').format(data['timestamp'].toDate()),
              'read': data['read'] ?? false,
            };
          }).toList();

          return NotificationsBody(notifications: notifications);
        },
      ),
    );
  }
}

class NotificationsBody extends StatelessWidget {
  final List<Map<String, dynamic>> notifications;

  const NotificationsBody({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    TasksController tasksController=Get.find();
    return Column(
        children: [
          Container(
            height: 150,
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
            padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                gapW40,
                Text(
                  'notifications_label'.tr,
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
          ),
          // gapH20,
          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notif = notifications[index];
                Timestamp timestamp = notif['timestamp'];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ReusableWhiteCard(
                    // onTap: (){
                    //   tasksController.changeNotificationStatus(notif['id']);
                    // },
                    trailingWidget: InkWell(
                      onTap: (){tasksController.changeNotificationStatus(notif['id']);},
                      child: Icon(
                        notif['read'] ? Icons.visibility : Icons.visibility_off,
                        color: notif['read'] ? Colors.green : Colors.grey,
                      ),
                    ),
                    title: notif['title'],
                    leadingText: timeAgo(timestamp.toDate()),
                    subtitle: notif['body'].toString().tr,
                    date: notif['date'],
                  ),
                );
              },
            ),
          ),
          gapH40,
        ],
    );
  }
}


class NotificationCard extends StatelessWidget {
  final String title;
  final String body;
  final String date;
  final bool isSeen;
  final Function onTap;

  const NotificationCard({
    super.key,
    required this.title,
    required this.body,
    required this.date,
    required this.isSeen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: InkWell(
          onTap: (){onTap();},
          child: Icon(
            isSeen ? Icons.visibility : Icons.visibility_off,
            color: isSeen ? Colors.green : Colors.grey,
          ),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(body),
            SizedBox(height: 4),
            Text(date, style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}