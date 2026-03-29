import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/application_model.dart';


class ApplicationsController extends GetxController {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  // final UserController userC = Get.find<UserController>();

  final RxList<ApplicationModel> myApplications = <ApplicationModel>[].obs;
  final RxList<ApplicationModel> companyApplications = <ApplicationModel>[].obs;

  StreamSubscription<QuerySnapshot>? _appsSub;

  final box = GetStorage();
  final uid = ''.obs;
  final role = ''.obs; // 'student' or 'company'
  @override
  void onInit() {
    uid.value = box.read('uid') ?? '';
    role.value = box.read('type') ?? '';
    super.onInit();
    startListener();
  }

  String get userId => uid.value;
  bool get isCompany => role.value == 'company';
  bool get isStudent => role.value == 'student';

  void startListener() {
    _appsSub?.cancel();
    _appsSub = db.collection('applications').snapshots().listen((snap) {
      final all = snap.docs.map((d) => ApplicationModel.fromMap(d.data(), d.id)).toList();

      myApplications.value = all.where((a) => a.studentId == userId).toList();

      if (isCompany) {
        companyApplications.value = all.where((a) => a.companyId == userId).toList();
      } else {
        companyApplications.clear();
      }
    });
  }

  Future<void> fetchApplicationsForTask(String taskId) async {
    final snap = await db.collection('applications').where('taskId', isEqualTo: taskId).get();
    companyApplications.value = snap.docs.map((d) => ApplicationModel.fromMap(d.data(), d.id)).toList();
  }

  @override
  void onClose() {
    _appsSub?.cancel();
    super.onClose();
  }
}
