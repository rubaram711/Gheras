import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationModel {
  final String id;
  final String taskId;
  final String studentId;
  final String studentName;
  final String companyId;
  final String companyName;
  final String status; // pending | accepted | rejected
  final String? studentCv;
  final Timestamp? createdAt;

  ApplicationModel({
    required this.id,
    required this.taskId,
    required this.studentId,
    required this.companyId,
    required this.studentName,
    required this.companyName,
    required this.status,
    this.studentCv,
    this.createdAt,
  });

  factory ApplicationModel.fromMap(Map<String, dynamic> map, String id) {
    return ApplicationModel(
      id: id,
      taskId: map['taskId'] ?? '',
      studentId: map['studentId'] ?? '',
      companyId: map['companyId'] ?? '',
      studentName: map['studentName'] ?? '',
      companyName: map['companyName'] ?? '',
      status: map['status'] ?? 'pending',
      studentCv: map['studentCv'],
      createdAt: map['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'taskId': taskId,
      'studentId': studentId,
      'companyId': companyId,
      'studentName': studentName,
      'companyName': companyName,
      'status': status,
      'studentCv': studentCv,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
