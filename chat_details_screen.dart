import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';

class ChatDetailsScreen extends StatelessWidget {
  const ChatDetailsScreen({super.key, required this.chatData});
  final ChatDataModel chatData;
  Widget _buildMessageBubble(String message, bool isMe) {
  return Align(
    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe ? const Color(0xFF005C4B) : const Color(0xFF1F2C34),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(message, style: const TextStyle(color: Colors.white)),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title:  Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(chatData.imagePath),
            ),
            const SizedBox(width: 10),
            Text(
              chatData.name,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 30),
        ],
      ),
     body: Column(
  children: [
    // منطقة الرسائل
    Expanded(
      child: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          _buildMessageBubble("السلام عليكم", false),
          _buildMessageBubble("وعليكم السلام، كيف حالك؟", true),
          _buildMessageBubble("بخير الحمد لله، وأنت؟", false),
        ],
      ),
    ),
    // منطقة كتابة الرسالة
    Container(
      padding: const EdgeInsets.all(10),
      color: const Color(0xFF1F2C34),
      child: Row(
        children: [
          const Icon(Icons.add, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "مراسلة",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.black,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.mic, color: Colors.white),
        ],
      ),
    ),
  ],
),
    );
  }
}
