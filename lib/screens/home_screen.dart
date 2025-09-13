import 'package:flutter/material.dart';
import 'package:whatsapp_clone/screens/calls_screen.dart';
import 'package:whatsapp_clone/screens/chats_screen.dart';
import 'package:whatsapp_clone/screens/updates_screen.dart';

import 'communities_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  static const TextStyle optionStyle = TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.bold,
  );
  List<Widget> screens = [
    ChatsScreen(),
    UpdatesScreen(),
    CommunitiesScreen(),
    CallsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              height: 300,
              child: screens.elementAt(currentIndex),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(
            icon: Badge(label: Text('3',),child: Icon(Icons.chat_outlined)),
            selectedIcon: Badge(label: Text('3'),child: Icon(Icons.chat,color: Color(0xff075e54))),
            label: 'Chat',
          ),
          NavigationDestination(
              selectedIcon: Icon(Icons.group_work,color: Color(0xff075e54)),
              icon: Icon(Icons.group_work_outlined),
              label: 'Updates'),
          NavigationDestination(
              selectedIcon: Icon(Icons.group,color: Color(0xff075e54)),
              icon: Icon(Icons.group_outlined),
              label: 'Communities'
          ),
          NavigationDestination(
            icon: Badge(child: Icon(Icons.phone_outlined)),
            selectedIcon: Badge(child: Icon(Icons.phone,color: Color(0xff075e54),)),
            label: 'Calls',
          ),
        ],
        selectedIndex: currentIndex,
        indicatorColor: Color(0xFFdcf8c6),
        onDestinationSelected: _onItemTapped,
        backgroundColor: Colors.white,
      ),
    );
  }
}
