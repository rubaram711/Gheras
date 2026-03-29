import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:get/get.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import 'chat_service.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String senderId;
  final String receiverId;
  final String receiverName;
  final String receiverEmail;
  final String? img;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.senderId,
    required this.receiverId,
    required this.receiverName,
    required this.receiverEmail,
    required this.img,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatService _chatService = ChatService();
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  bool showEmojiPicker = false;

  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        0,
        duration: Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void initState() {
    FirebaseFirestore.instance.collection('chats').doc(widget.chatId).update({
      'inChat.${widget.senderId}': true,
    });

    FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.chatId)
        .snapshots()
        .listen((chatDoc) {
          final data = chatDoc.data();
          if (data == null) return;

          final unreadKey = 'unread_${widget.senderId}';
          if ((data[unreadKey] ?? 0) > 0) {
            // إعادة تعيين unread للمستخدم الحالي
            FirebaseFirestore.instance
                .collection('chats')
                .doc(widget.chatId)
                .update({unreadKey: 0});
          }
        });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 200,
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
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    gapW40,
                    Text(
                      'messages'.tr,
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
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('chats')
                      .doc(widget.chatId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return Text("messages".tr);

                    final data = snapshot.data!.data() as Map<String, dynamic>;
                    final inChat = data['inChat'] ?? {};
                    final otherId = widget.receiverId;
                    final online = inChat[otherId] ?? false;

                    return ListTile(
                      leading: Stack(
                        children: [
                          CircleAvatar(
                            radius: 32,
                            backgroundColor: Colors.grey,
                            backgroundImage:
                                (widget.img != null && widget.img!.isNotEmpty)
                                ? MemoryImage(base64Decode(widget.img ?? ''))
                                : null,
                            child: (widget.img == null || widget.img!.isEmpty)
                                ? Icon(
                                    Icons.person_outline,
                                    size: 50,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          online
                              ? Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: CircleAvatar(
                                    radius: 8,
                                    backgroundColor: Colors.white,
                                    child: CircleAvatar(
                                      radius: 6,
                                      backgroundColor: Colors.green,
                                    ),
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      ),
                      title: Text(
                        widget.receiverName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(widget.receiverEmail),
                      onTap: () {},
                    );
                  },
                ),
              ],
            ),
          ),
          // gapH10,
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('messages')
                  .doc(widget.chatId)
                  .collection('messages')
                  .orderBy('timestamp', descending: true) // أحدث رسالة بالأسفل
                  .snapshots(),
              builder: (context, snap) {
                if (!snap.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                final msgs = snap.data!.docs;

                return ListView.builder(
                  controller: scrollController,
                  reverse: true, // يجعل أحدث رسالة بالأسفل
                  padding: EdgeInsets.all(12),
                  itemCount: msgs.length,
                  itemBuilder: (_, i) {
                    final m = msgs[i];
                    final isMe = m['senderId'] == widget.senderId;

                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Column(
                          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                        children: [
                          Text(m['timestamp']==null?'':DateFormat('hh:mm a').format(m['timestamp'].toDate()),style: Get.theme.textTheme.labelLarge,),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 1),
                            padding:
                                m['imageBase64'] != null &&
                                    m['imageBase64'] != ""
                                ? EdgeInsets.all(0)
                                : EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 30,
                                  ),
                            decoration: BoxDecoration(
                              color:
                                  m['imageBase64'] != null &&
                                      m['imageBase64'] != ""
                                  ? Get.theme.scaffoldBackgroundColor
                                  : isMe
                                  ? Primary.primary
                                  : Primary.sand,
                              borderRadius: isMe
                                  ? BorderRadius.only(
                                      topLeft: Radius.circular(18),
                                      bottomLeft: Radius.circular(18),
                                      bottomRight: Radius.circular(18),
                                    )
                                  : BorderRadius.only(
                                      topLeft: Radius.circular(18),
                                      topRight: Radius.circular(18),
                                      bottomRight: Radius.circular(18),
                                    ),
                            ),
                            child:
                                m['imageBase64'] != null &&
                                    m['imageBase64'] != ""
                                ? Image.memory(
                                    base64Decode(m['imageBase64']),
                                    height: 260,
                                    width: 220,
                                  )
                                : Text(
                                    m['text'] ?? "",
                                    style: TextStyle(
                                      color: isMe ? Colors.white : Colors.black,
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // إدخال الرسائل
          _buildMessageInput(),
          // Emoji Picker
          if (showEmojiPicker)
            SizedBox(
              height: 250,
              child: EmojiPicker(
                onEmojiSelected: (category, emoji) {
                  messageController.text += emoji.emoji;
                  setState(() {});
                },
                config: Config(
                  height: 256,
                  emojiViewConfig: EmojiViewConfig(
                    backgroundColor:
                        Get.theme.scaffoldBackgroundColor == Colors.black
                        ? Color(0xFF2C2C2E)
                        : Primary.almond, // خلفية منطقة الإيموجيات
                  ),
                  categoryViewConfig: CategoryViewConfig(
                    backgroundColor: Primary.primary, // شريط التصنيفات
                    iconColor: Colors.white54, // لون الأيقونات غير المختارة
                    iconColorSelected: Colors.white, // لون الأيقونة المختارة
                  ),
                  bottomActionBarConfig: BottomActionBarConfig(
                    backgroundColor: Primary.primary, // شريط السكن تون تحت
                    buttonColor: Primary.primary,
                  ),
                  searchViewConfig: SearchViewConfig(
                    backgroundColor: Primary.primary, // خلفية شريط البحث
                    hintTextStyle: TextStyle(color: Colors.white54),
                    inputTextStyle: TextStyle(color: Colors.white),
                  ),
                  skinToneConfig: SkinToneConfig(
                    enabled: true,
                    indicatorColor: Colors.white,
                  ),

                  viewOrderConfig: ViewOrderConfig(
                    top: EmojiPickerItem.categoryBar,
                    middle: EmojiPickerItem.emojiView,
                    bottom: EmojiPickerItem.searchBar,
                  ),
                ),
              ),
            ),

          gapH56,
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.emoji_emotions_outlined,
            color: Get.theme.scaffoldBackgroundColor == Colors.white
                ? Get.theme.iconTheme.color
                : Colors.white,
          ),
          onPressed: () {
            FocusScope.of(context).unfocus();
            setState(() => showEmojiPicker = !showEmojiPicker);
          },
        ),
        IconButton(
          icon: Icon(
            Icons.image,
            color: Get.theme.scaffoldBackgroundColor == Colors.white
                ? Get.theme.iconTheme.color
                : Colors.white,
          ),
          onPressed: () =>
              _chatService.sendImage(widget.senderId, widget.receiverId),
        ),
        Expanded(
          child: TextField(
            controller: messageController,
            onTap: () => setState(() => showEmojiPicker = false),
            decoration: InputDecoration(
              hintText: "write_a_reply".tr,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
        IconButton(
          icon: Icon(
            Icons.send,
            color: Get.theme.scaffoldBackgroundColor == Colors.white
                ? Get.theme.iconTheme.color
                : Colors.white,
          ),
          onPressed: () async {
            final text = messageController.text.trim();
            if (text.isEmpty) return;

            await _chatService.sendMessage(
              senderId: widget.senderId,
              receiverId: widget.receiverId,
              text: text,
            );

            messageController.clear(); // تنظيف فوري للنص

            scrollToBottom();
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    FirebaseFirestore.instance.collection('chats').doc(widget.chatId).update({
      'inChat.${widget.senderId}': false,
    });
    super.dispose();
  }
}
