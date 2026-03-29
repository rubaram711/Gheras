import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../LocalNotification/notifications_services.dart';
import '../models/task_model.dart';
import 'dart:convert';
import 'dart:io';

class TasksController extends GetxController {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  // final UserController userC = Get.find<UserController>();
  StreamSubscription<QuerySnapshot>? _notificationsSub;

  final RxList<TaskModel> availableTasks = <TaskModel>[].obs;
  final RxList<TaskModel> myInProgress = <TaskModel>[].obs;
  final RxList<TaskModel> myRequired = <TaskModel>[].obs;
  final RxList<TaskModel> myCompleted = <TaskModel>[].obs;
  final RxList<TaskModel> companyTasks = <TaskModel>[].obs;
  final RxList<TaskModel> requiredTasks = <TaskModel>[].obs;
  final RxList<TaskModel> ongoingTasks = <TaskModel>[].obs;
  final RxList<TaskModel> completedTasks = <TaskModel>[].obs;

  final searchQuery = ''.obs;

  final minSalary = 20.0.obs;
  final maxSalary = 2000.0.obs;

  final selectedDurationValue = 0.obs;
  final selectedMode = ''.obs;
  final selectedTaskType = ''.obs;

  final filteredAvailableTasks = <TaskModel>[].obs; // 1, 7, 30



  StreamSubscription<QuerySnapshot>? _tasksSub;
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    startListener();
  }

    String get userId =>  box.read('uid');
  bool get isCompany => box.read('user')['type'] ?? '' == 'company';
  bool get isStudent => box.read('user')['type'] ?? '' == 'student';

  void startListener() {
    _tasksSub?.cancel();
    _tasksSub = db.collection('tasks').snapshots().listen((snap) {
      final all = snap.docs.map((d) => TaskModel.fromMap(d.data(), d.id)).toList();

      requiredTasks.value = all.where((t) => t.status == 'required' &&  t.companyId == userId).toList();
      ongoingTasks.value = all.where((t) => t.status == 'in_progress' &&  t.companyId == userId).toList();
      completedTasks.value = all.where((t) => t.status == 'done' &&  t.companyId == userId).toList();
      availableTasks.value = all.where((t) => t.status == 'required').toList();
      filterAvailableTasks();
        // availableTasks.value = all.where((t) => t.status == 'open').toList();
        myInProgress.value = all.where((t) => t.status == 'in_progress' &&
            t.assignedTo == userId).toList();
        myCompleted.value =
            all.where((t) => t.status == 'done' && t.assignedTo == userId)
                .toList();
        myRequired.value = all.where((t) => t.status == 'required').toList();


      if (isCompany) {
        companyTasks.value = all.where((t) => t.companyId == userId).toList();
      } else {
        companyTasks.clear();
      }
    });
  }

  Future<String> createTask(TaskModel model) async {
    final ref = await db.collection('tasks').add(model.toMap());
    return ref.id;
  }

  Future<void> editTask(String taskId, Map<String, dynamic> updates) async {
    await db.collection('tasks').doc(taskId).update(updates);
  }

  Future<void> applyForTask(String taskId) async {
    // Prevent duplicate application by same student for same task
    final existing = await db.collection('applications')
        .where('taskId', isEqualTo: taskId)
        .where('studentId', isEqualTo: userId)
        .get();

    if (existing.docs.isNotEmpty) {
      throw Exception('You already applied for this task');
    }

    // get companyId from task
    final taskSnap = await db.collection('tasks').doc(taskId).get();
    if (!taskSnap.exists) throw Exception('Task not found');
    final taskData = taskSnap.data()!;
    final companyId = taskData['companyId'] ?? '';
    final companyName = taskData['companyName'] ?? '';

    await db.collection('applications').add({
      'taskId': taskId,
      'studentId': userId,
      'companyId': companyId,
      'studentName':  box.read('user')['name'],
      'companyName': companyName,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> markAsDone(String taskId) async {
    await db.collection('tasks').doc(taskId).update({'status': 'done'});
  }

  Future<void> acceptStudent(String applicationId, String taskId,String taskTitle, String studentId, String studentName) async {
    db.collection("Notifications").add({
      'toUid': studentId, // uid الطالب
      'title': taskTitle,
      'body': "your_apply_accepted",
      'timestamp': FieldValue.serverTimestamp(),
      'read': false,
    });

    final batch = db.batch();
    final taskRef = db.collection('tasks').doc(taskId);
    batch.update(taskRef, {'status': 'in_progress', 'assignedTo': studentId,'studentName':studentName});

    final appsSnap = await db.collection('applications').where('taskId', isEqualTo: taskId).get();
    for (var doc in appsSnap.docs) {
      final ref = db.collection('applications').doc(doc.id);
      if (doc.id == applicationId) {
        batch.update(ref, {'status': 'accepted'});
      } else {
        batch.update(ref, {'status': 'rejected'});
      }
    }

    await batch.commit();
  }

  Future<void> rejectStudent(String applicationId, String taskId,String taskTitle, String studentId, String studentName) async {
    db.collection("Notifications").add({
      'toUid': studentId, // uid الطالب
      'title': taskTitle,
      'body': "your_apply_rejected",
      'timestamp': FieldValue.serverTimestamp(),
      'read': false,
    });

    await FirebaseFirestore.instance
        .collection('applications')
        .doc(applicationId)
        .update({'status': 'rejected'});
  }

  List<Map<String, dynamic>> getEmployees() {
    // employees = الطلاب الذين تم قبولهم على أي مهمة للشركة حالياً
    final acceptedApps = <Map<String, dynamic>>[];
    for (var task in ongoingTasks) {
      if (task.status == 'in_progress' && task.assignedTo != null) {
        acceptedApps.add({
          'task': task,
          'studentId': task.assignedTo,
          'studentName': task.studentName,
        });
      }
    }
    return acceptedApps;
  }

  void filterAvailableTasks() {
    List<TaskModel> list = availableTasks.toList();

    // بحث بالعنوان
    if (searchQuery.value.isNotEmpty) {
      list = list.where((t) =>
          t.title.toLowerCase().contains(searchQuery.value.toLowerCase())).toList();
    }

    // فلترة السعر
    list = list.where((t) =>
    t.salary >= minSalary.value && t.salary <= maxSalary.value).toList();

    // مدة المهمة
    // if (selectedDurationValue.value != 0) {
    //   list = list.where((t) => t.durationValue == selectedDurationValue.value).toList();
    // }
    if (selectedDurationValue.value != 0) {
      // 1 = قصيرة (Short, 2-4 hours)
      // 2 = متوسطة (Medium, >4-7 hours)
      // 3 = طويلة (Long, >7-10 hours)

      list = list.where((t) {
        if (t.durationUnit != 'hours' && t.durationUnit != 'ساعات') return false;

        if (t.durationValue == null) return false;

        final duration = t.durationValue!.toDouble();

        if (selectedDurationValue.value == 1) {
          // قصيرة: بين 2 و 4 ساعات (شاملة)
          return duration >= 2 && duration <= 4;
        } else if (selectedDurationValue.value == 2) {
          // متوسطة: أكبر من 4 وأقل أو يساوي 7 ساعات
          return duration > 4 && duration <= 7;
        } else if (selectedDurationValue.value == 3) {
          // طويلة: أكبر من 7 وأقل أو يساوي 10 ساعات
          return duration > 7 && duration <= 10;
        }
        return true; // في حال كانت القيمة المختارة غير صالحة
      }).toList();
    }

    // نوع العمل (remote | onsite)
    if (selectedMode.value.isNotEmpty) {
      list = list.where((t) => t.mode == selectedMode.value).toList();
    }

    // نوع المهمة
    if (selectedTaskType.value.isNotEmpty) {
      list = list.where((t) => t.taskType == selectedTaskType.value).toList();
    }

    filteredAvailableTasks.value = list;
  }


  final _picker = ImagePicker();
  String base64ImageReceipt='';
  Future<void> pickReceipt() async {
    try {
      Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);

      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) {
        Get.back();
        return;
      }

      final fileBytes = await File(picked.path).readAsBytes();
      final base64Image = base64Encode(fileBytes);

      base64ImageReceipt=base64Image;
      update();
      Get.back();
    } catch (e) {
      Get.back();
      Get.snackbar("error".tr, e.toString());
    }
  }
  Future<void> uploadReceipt(String taskId) async {
    try {
      Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);

      await FirebaseFirestore.instance.collection("tasks").doc(taskId).set({
        "receiptBase64": base64ImageReceipt,
        "receiptStatus": "waiting",
        'receiptDate': DateFormat('dd-MM-yyyy').format(DateTime.timestamp()),
      }, SetOptions(merge: true));

      update();
      Get.back();
      Get.back();
      Get.snackbar("success".tr, "receipt_uploaded_successfully".tr);
    } catch (e) {
      Get.back();
      Get.snackbar("error".tr, e.toString());
    }
  }

  Future<void> markReceiptAsSeen(String taskId) async {
    try {
      await db.collection('tasks').doc(taskId).update({
        "receiptStatus": "seen",
        "receiptSeenAt": FieldValue.serverTimestamp(),
      });
      update();
    } catch (e) {
    }
  }


  void listenNotifications(String uid) {
    _notificationsSub?.cancel(); // إلغاء أي استماع سابق

    _notificationsSub = FirebaseFirestore.instance
        .collection('Notifications')
        .where('toUid', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .listen((snapshot) {
      for (var docChange in snapshot.docChanges) {
        if (docChange.type == DocumentChangeType.added) {
          final data = docChange.doc.data();
          if (data != null) {
            showLocalNotification(data['title'], data['body']);
          }
        }
      }
    });
  }


  Future<void> changeNotificationStatus(String notificationId) async {
    await FirebaseFirestore.instance
        .collection('Notifications')
        .doc(notificationId)
        .update({'read': true});
  }


  @override
  void onClose() {
    _tasksSub?.cancel();
    _notificationsSub?.cancel();
    super.onClose();
  }
}





