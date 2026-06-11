import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  final String avatarUrl;

   ChatScreen({
    Key? key,
   this.contactName ="اسم المستخدم ",
    this.avatarUrl = "https://placekitten.com/200/200", // صورة افتراضية
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  
  // قائمة رسائل وهمية للتجربة (Mock Data)
  final List<Map<String, dynamic>> _messages = [
    {"text": "وعليكم السلام، كيف حالك؟", "isMe": false, "time": "10:02 AM"},
    {"text": "مرحباً، هل قمت بتجهيز واجهة الدردشة؟", "isMe": true, "time": "10:01 AM"},
    {"text": "السلام عليكم", "isMe": false, "time": "10:00 AM"},
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.insert(0, {
          "text": _messageController.text.trim(),
          "isMe": true,
          "time": "الآن",
        });
        _messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECE5DD), // لون خلفية محادثات واتساب
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54), // لون واتساب الأخضر الداكن
        leadingWidth: 70,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.arrow_back, color: Colors.white),
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(widget.avatarUrl),
              ),
            ],
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.contactName,
              style: const TextStyle(fontSize: 18.5, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const Text(
              "متصل الآن",
              style: TextStyle(fontSize: 13, color: Colors.white70),
            )
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.videocam, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.call, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // منطقة عرض الرسائل
          Expanded(
            child: ListView.builder(
              reverse: true, // لعرض أحدث الرسائل في الأسفل
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildMessageBubble(
                  message: msg['text'],
                  isMe: msg['isMe'],
                  time: msg['time'],
                );
              },
            ),
          ),
          // منطقة إدخال النص
          _buildMessageInput(),
        ],
      ),
    );
  }

  // تصميم فقاعة الرسالة (Message Bubble)
  Widget _buildMessageBubble({required String message, required bool isMe, required String time}) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 45,
        ),
        child: Card(
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: isMe ? const Color(0xFFE2FFC7) : Colors.white, // ألوان رسائل واتساب
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 30, // مساحة للوقت
                  top: 5,
                  bottom: 20, // مساحة للوقت
                ),
                child: Text(
                  message,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 10,
                child: Row(
                  children: [
                    Text(
                      time,
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 5),
                    if (isMe) const Icon(Icons.done_all, size: 15, color: Colors.blue), // علامة القراءة
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تصميم حقل إدخال النص السفلي
  Widget _buildMessageInput() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: "مراسلة",
                        border: InputBorder.none,
                      ),
                      onSubmitted: (value) => _sendMessage(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: Colors.grey),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.grey),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 5),
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFF128C7E),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}