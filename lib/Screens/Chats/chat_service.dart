import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../const/extensions.dart';


class ChatService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// الحصول على chatId ثابت للطرفين
  String getChatId(String user1Id, String user2Id) {
    final sorted = [user1Id, user2Id]..sort();
    return sorted.join("_");
  }

  /// إنشاء أو التأكد من وجود chat بين طرفين
  Future<void> createOrEnsureChat(String user1Id, String user2Id) async {
    final chatId = getChatId(user1Id, user2Id);
    final chatRef = _db.collection('chats').doc(chatId);

    final doc = await chatRef.get();
    if (!doc.exists) {
      await chatRef.set({
        'Users': [user1Id, user2Id],
        'lastMessage': '',
        'lastMessageTime': FieldValue.serverTimestamp(),
        'unread_$user1Id': 0,
        'unread_$user2Id': 0,
      });
    }
  }

  /// إرسال رسالة نصية أو صورة
  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    String? text,
    String? imageBase64,
  }) async {
    final chatId = getChatId(senderId, receiverId);
    final chatRef = _db.collection('chats').doc(chatId);

    await _db.collection('messages').doc(chatId).collection('messages').add({
      'senderId': senderId,
      'text': text ?? '',
      'imageBase64': imageBase64 ?? '',
      'timestamp': FieldValue.serverTimestamp(),
    });

    await chatRef.update({
      'lastMessage': text ?? '📷 ${'image'.tr}',
      'lastMessageTime': FieldValue.serverTimestamp(),
      'unread_$receiverId': FieldValue.increment(1),
    });
  }

  /// إرسال صورة
  Future<void> sendImage(String senderId, String receiverId) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final bytes = await picked.readAsBytes();
    final base64Image = base64Encode(bytes);

    await sendMessage(
        senderId: senderId, receiverId: receiverId, imageBase64: base64Image);
  }

  /// جلب قائمة المستخدمين حسب نوع الحالي مع معلومات chat + بحث
  Stream<List<Map<String, dynamic>>> getUsersWithChatInfo(
      String currentUserId, String currentUserType,
      {String? search}) async* {
    QuerySnapshot usersSnapshot;

    if (currentUserType == 'student') {
      usersSnapshot =
      await _db.collection('Users').where('type', isEqualTo: 'company').get();
    } else {
      usersSnapshot =
      await _db.collection('Users').where('type', isEqualTo: 'student').get();
    }

    var otherUsers = usersSnapshot.docs;

    if (search != null && search.isNotEmpty) {
      otherUsers = otherUsers
          .where((u) => (u['name'] ?? '')
          .toString()
          .toLowerCase()
          .contains(search.toLowerCase()))
          .toList();
    }

    await for (var chats in _db
        .collection('chats')
        .where('Users', arrayContains: currentUserId)
        .snapshots()) {
      List<Map<String, dynamic>> result = [];

      for (var user in otherUsers) {
        String otherId = user.id;
        final chatId = getChatId(currentUserId, otherId);

        var chatDoc =
        chats.docs.firstWhereOrNull((doc) => doc.id == chatId); // مهم

        result.add({
          'userId': otherId,
          'name': user['name'] ?? 'لا يوجد اسم',
          'email': user['email'] ?? '',
          'profileImageBase64': user['photo'] ?? '',
          'lastMessage': chatDoc?['lastMessage'] ?? "",
          'lastMessageTime': chatDoc?['lastMessageTime'],
          'unread': chatDoc?['unread_$currentUserId'] ?? 0,
          'chatId': chatId,
        });
      }

      result.sort((a, b) {
        var t1 = a['lastMessageTime'];
        var t2 = b['lastMessageTime'];
        if (t1 == null) return 1;
        if (t2 == null) return -1;
        return t2.compareTo(t1);
      });

      yield result;
    }
  }
}




