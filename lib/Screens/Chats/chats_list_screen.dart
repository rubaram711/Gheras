import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/const/Sizes.dart';
import 'package:nomou/const/colors.dart';
import 'dart:convert';
import 'chat_service.dart';
import 'chat_screen.dart';
import '../../const/functions.dart';


class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final ChatService _chatService = ChatService();
  final TextEditingController searchController = TextEditingController();
  String searchText = '';
  late String myId;
  late String myType;

  @override
  void initState() {
    super.initState();
    myId = box.read('uid');
    myType = box.read('user')['type']; // student أو company
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 150,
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
                      .borderColor,
                  blurRadius: 10.0,
                  spreadRadius: 2.0,
                  offset: Offset(0, 2),
                  // -----------------------------------------------------------------
                ),
              ],
            ),

            width: double.infinity,
            // padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

               Text('messages'.tr,   style: const TextStyle(
                 fontWeight: FontWeight.bold,
                 fontSize: 20,
               ),)
              ],
            ),
          ),
          gapH10,
          PreferredSize(
            preferredSize: Size.fromHeight(50),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "search_for_conversation".tr,
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Others.borderColor)),
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (val) => setState(() => searchText = val),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream:
              _chatService.getUsersWithChatInfo(myId, myType, search: searchText),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
            
                final list = snapshot.data!;
            
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) {
                    final c = list[i];
                    final img = c['profileImageBase64'];
                    return Column(
                      children: [
                        ListTile(
                          leading: CircleAvatar(
                            radius: 32,
                            backgroundColor: Colors.grey,
                            backgroundImage:
                            (img != null && img.isNotEmpty) ? MemoryImage(base64Decode(img)) : null,
                            child: (img == null || img.isEmpty) ? Icon( Icons.person_outline,
                              size: 50,
                              color:Colors.white,) : null,
                          ),
                          title: Text(c['name'],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                          subtitle:
                          Text(c['lastMessage'].isEmpty ? "start_conversation".tr : c['lastMessage']),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (c['lastMessageTime'] != null)
                                Text(timeAgo(c['lastMessageTime'].toDate()),
                                    style: TextStyle(fontSize: 12)),
                              if (c['unread'] > 0)
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Primary.primary,
                                  child: Text("${c['unread']}",
                                      style: TextStyle(fontSize: 12, color: Colors.white)),
                                )
                            ],
                          ),
                          onTap: () async {
                            await _chatService.createOrEnsureChat(myId, c['userId']);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ChatScreen(
                                    chatId: c['chatId'],
                                    senderId: myId,
                                    receiverId: c['userId'],
                                    receiverEmail: c['email'],
                                    receiverName: c['name'],
                                    img: img,
                                  )),
                            );
                          },
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.grey,
                                Colors.white,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                        )

                        // Center(child: Divider(endIndent: 40,indent: 40,color: Others.btnBg,))
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


