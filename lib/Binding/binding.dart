import 'package:get/get.dart';
import 'package:nomou/controllers/application_controller.dart';
import 'package:nomou/controllers/auth_controller.dart';
import 'package:nomou/controllers/home_controller.dart';
import 'package:nomou/controllers/profile_controller.dart';
import '../controllers/task_controller.dart';



class MyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<TasksController>(() => TasksController());
    Get.lazyPut<ApplicationsController>(() => ApplicationsController());
  }
}