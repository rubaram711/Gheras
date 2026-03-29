import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ChatController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String getChatId(String user1, String user2) {
    return user1.hashCode <= user2.hashCode ? "$user1-$user2" : "$user2-$user1";
  }

  Future<void> sendMessage(String chatId, String senderId, String text) async {
    if (text.trim().isEmpty) return;

    await firestore.collection("chats").doc(chatId).collection("messages").add({
      "senderId": senderId,
      "text": text,
      "imageUrl": "",
      "time": FieldValue.serverTimestamp(),
      "isSeen": false,
    });

    await firestore.collection("chats").doc(chatId).set({
      "lastMessage": text,
      "lastMessageTime": FieldValue.serverTimestamp(),
      "members": [senderId],
    }, SetOptions(merge: true));
  }

  Future<void> sendImageMessage(String chatId, String senderId) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    final ref = FirebaseStorage.instance.ref().child("chat_files/$chatId/$fileName.jpg");

    await ref.putFile(File(picked.path));
    final imageUrl = await ref.getDownloadURL();

    await firestore.collection("chats").doc(chatId).collection("messages").add({
      "senderId": senderId,
      "text": "",
      "imageUrl": imageUrl,
      "time": FieldValue.serverTimestamp(),
      "isSeen": false,
    });

    await firestore.collection("chats").doc(chatId).update({
      "lastMessage": "📷 ${'image'.tr}",
      "lastMessageTime": FieldValue.serverTimestamp(),
    });
  }

  Future<void> markMessagesAsSeen(String chatId, String currentUser) async {
    final unread = await firestore
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .where("senderId", isNotEqualTo: currentUser)
        .where("isSeen", isEqualTo: false)
        .get();

    for (var msg in unread.docs) {
      msg.reference.update({"isSeen": true});
    }
  }
}
