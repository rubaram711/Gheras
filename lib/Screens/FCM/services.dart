import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> saveTokenToDatabase() async {
  String? token = await FirebaseMessaging.instance.getToken();
  String uid = FirebaseAuth.instance.currentUser!.uid;

  await FirebaseFirestore.instance.collection('Users').doc(uid).update({
    'fcmToken': token,
  });
}




void sendApprovalNotification(String uid) async {
  final response = await http.post(
    Uri.parse('http://localhost:3000/notify'), // إذا على نفس الجهاز
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'uid': uid}),
  );

  print(response.body);
}