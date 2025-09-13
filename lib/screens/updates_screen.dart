import 'package:flutter/material.dart';
import 'package:whatsapp_clone/ui/UpdatesHorizontalList.dart';

import '../models/UpdateModel.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  final List<UpdateModel> demoUpdates = [
    UpdateModel(
      id: "u1",
      userId: "alice",
      userName: "Alice",
      avatarUrl:
          "https://images.unsplash.com/photo-1754808398672-8b6694a2ea60?q=80&w=1978&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: UpdateType.image,
      contentUrl:
          "https://plus.unsplash.com/premium_photo-1757649887462-734aafd59867?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",

      caption: "Good morning ☀️",
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    UpdateModel(
      id: "u2",
      userId: "bob",
      userName: "Bob",
      avatarUrl:
          "https://images.unsplash.com/photo-1754808398672-8b6694a2ea60?q=80&w=1978&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",

      type: UpdateType.video,
      contentUrl:
          "https://plus.unsplash.com/premium_photo-1757649913127-68d781c10b4f?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      caption: "At the beach 🏖️",
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      isViewed: true,
    ),
    UpdateModel(
      id: "u3",
      userId: "charlie",
      userName: "Charlie",
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: UpdateType.text,
      contentUrl:
          "https://plus.unsplash.com/premium_photo-1757637871816-221a63ff7f3c?q=80&w=773&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isMuted: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Text(
          "Updates",
          style: TextStyle(
            color: Color(0xff000000),
            fontWeight: FontWeight.normal,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search_rounded)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
        backgroundColor: Colors.white,
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              "Statuses",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          UpdatesHorizontalList(updates: demoUpdates),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Channels",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Explore'),
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                      Color(0xFFF6F5F3),
                    ),
                    foregroundColor: MaterialStateProperty.all(
                      Color(0xFF202223),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
