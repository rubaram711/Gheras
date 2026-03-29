import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String title;
  final String companyId;
  final String companyName;
  final String description;
  final double salary;
  final int durationValue;
  final String durationUnit;
  final String mode; // remote | onsite
  final List<String> skills;
  final String status; //required | open | in_progress | done
  final String? assignedTo;
  final String? studentName;
  final Timestamp createdAt;
  final String taskType;
  final String? receiptStatus;
  final String? receiptBase64;
  final String? receiptDate;

  TaskModel({
    required this.id,
    required this.title,
    required this.companyId,
    required this.companyName,
    required this.description,
    required this.salary,
    required this.durationValue,
    required this.durationUnit,
    required this.mode,
    required this.skills,
    required this.status,
    required this.taskType,
    this.assignedTo,
    this.studentName,
    this.receiptBase64,
    this.receiptStatus,
    this.receiptDate,
    required this.createdAt,
  });

  factory TaskModel.fromMap(Map<String, dynamic> map, String id) {
    return TaskModel(
      id: id,
      title: map['title'] ?? '',
      companyId: map['companyId'] ?? '',
      companyName: map['companyName'] ?? '',
      description: map['description'] ?? '',
      salary: (map['salary'] ?? 0).toDouble(),
      durationValue: map['durationValue'] ?? '',
      durationUnit: map['durationUnit'] ?? '',
      mode: map['mode'] ?? 'remote',
      skills: List<String>.from(map['skills'] ?? []),
      status: map['status'] ?? 'open',
      assignedTo: map['assignedTo'],
      studentName: map['studentName'],
      receiptStatus: map['receiptStatus'],
      receiptBase64: map['receiptBase64'],
      receiptDate: map['receiptDate'],
      taskType: map['taskType'],
      createdAt: map['createdAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'companyId': companyId,
      'companyName': companyName,
      'description': description,
      'salary': salary,
      'durationValue': durationValue,
      'durationUnit': durationUnit,
      'mode': mode,
      'skills': skills,
      'status': status,
      'assignedTo': assignedTo,
      'studentName': studentName,
      'receiptStatus': receiptStatus,
      'receiptBase64': receiptBase64,
      'receiptDate': receiptDate,
      'taskType': taskType,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
