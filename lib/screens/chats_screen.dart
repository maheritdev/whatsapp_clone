import 'package:flutter/material.dart';

import '../models/ChatModel.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  List<ChatModel> demoChats = [
    ChatModel(
      id: "1",
      name: "Alice",
      lastMessage: "Hey! How are you?",
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      unreadCount: 2,
      isPinned: true,
    ),
    ChatModel(
      id: "2",
      name: "Flutter Devs",
      lastMessage: "Check out the new update 🚀",
      time: DateTime.now().subtract(const Duration(hours: 1)),
      avatarUrl:
          "https://plus.unsplash.com/premium_photo-1757344790406-3fadb5d47e8a?q=80&w=710&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      isGroup: true,
    ),
    ChatModel(
      id: "3",
      name: "Bob",
      lastMessage: "See you tomorrow!",
      time: DateTime.now().subtract(const Duration(days: 1)),
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      unreadCount: 0,
      isMuted: true,
    ),
    ChatModel(
      id: "4",
      name: "Alice",
      lastMessage: "Hey! How are you?",
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      unreadCount: 2,
      isPinned: false,
    ),
    ChatModel(
      id: "5",
      name: "Flutter Devs",
      lastMessage: "Check out the new update 🚀",
      time: DateTime.now().subtract(const Duration(hours: 1)),
      avatarUrl:
          "https://plus.unsplash.com/premium_photo-1757344790406-3fadb5d47e8a?q=80&w=710&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      isGroup: true,
    ),
    ChatModel(
      id: "6",
      name: "Bob",
      lastMessage: "See you tomorrow!",
      time: DateTime.now().subtract(const Duration(days: 1)),
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      unreadCount: 10,
      isMuted: true,
    ),
  ];

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    if (now.difference(time).inDays == 0) {
      // Same day → show HH:mm
      return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
    } else if (now.difference(time).inDays == 1) {
      return "Yesterday";
    } else {
      // Show day/month
      return "${time.day}/${time.month}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Text(
          "WhatsApp",
          style: TextStyle(
            color: Color(0xff1DAA61),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt_outlined)),
          IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
        ],
        backgroundColor: Colors.white,
        centerTitle: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                filled: true, // important to show background color
                fillColor: const Color(0xFFF6F5F4), // light grey background
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide.none, // remove default border
                ),
                hintText: 'Ask Meta AI or Search',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: demoChats.length,
              itemBuilder: (context, index) {
                return Container(
                  color: const Color(0xFFFFFFFFF), // light grey for each row background
                  child:  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ListTile(tileColor: Colors.white,
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          demoChats[index].avatarUrl,
                        ),
                      ),
                      title: Text(demoChats[index].name),
                      subtitle: Text(demoChats[index].lastMessage),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            _formatTime(demoChats[index].time),
                            style: TextStyle(
                              fontSize: 12,
                              color: demoChats[index].unreadCount > 0
                                  ? Color(0xff1DAA61)
                                  : Colors.grey,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 0,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (demoChats[index].isMuted)
                                  _StatusIcon(
                                    icon: Icons.volume_off,
                                    backgroundColor: Colors.transparent,
                                  ),
                                if (demoChats[index].isPinned)
                                  _StatusIcon(
                                    icon: Icons.push_pin,
                                    backgroundColor: Colors.transparent,
                                  ),
                                if (demoChats[index].unreadCount > 0)
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: Color(0xff1DAA61),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      demoChats[index].unreadCount.toString(),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add_comment_rounded, color: Colors.white),
        backgroundColor: Color(0xff1DAA61),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;

  const _StatusBadge({required this.text, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          color: Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;

  const _StatusIcon({required this.icon, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(icon, size: 14, color: Colors.grey),
    );
  }
}
