import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nomou/controllers/auth_controller.dart';
import 'package:nomou/controllers/chat_controller.dart';
import 'package:nomou/controllers/home_controller.dart';
import 'package:nomou/controllers/profile_controller.dart';
import '../Screens/Auth/login.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../controllers/task_controller.dart';

final box = GetStorage();

Future<void> logoutUser() async {
  await box.erase();
  // Get.reload<HomeController>();
  Get.reload<ChatController>();
  Get.reload<ProfileController>();
  // Get.reload<AuthController>();
  // Get.put(AuthController());
  Get.offAll(() => LoginScreen());
  Get.put(TasksController());
  Get.put(ChatController());
  Get.put(ProfileController());
}




String formatTimestampToCustomString(Timestamp timestamp) {
  final dateTime = timestamp.toDate();
  final formatter = DateFormat('dd MMMM, yy');

  return formatter.format(dateTime);
}

String timeAgo(DateTime t) {
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return "now".tr;
  if (d.inHours < 1) return "${d.inMinutes} ${'minute'.tr}";
  if (d.inDays < 1) return "${d.inHours} ${'hour'.tr}";
  return "${d.inDays} ${'day'.tr}";
}