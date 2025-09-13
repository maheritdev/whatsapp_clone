import 'package:flutter/material.dart';

class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen> {
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          backgroundColor: const Color(0xFFFFFFFF),
          appBar: AppBar(
            title: Text(
              "Communities",
              style: TextStyle(
                color: Color(0xff000000),
                fontWeight: FontWeight.normal,
              ),
            ),
            actions: [
              IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
            ],
            backgroundColor: Colors.white,
            centerTitle: false,
          ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Positioned(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                      alignment: Alignment.center,
                      children: [
                  Positioned(
                    child: Container(
                      child: Icon(Icons.group),
                      ),
                    ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child:  Icon(Icons.add, color: Colors.white, size: 20,),
                    ),
                ),
                  ],
                      ),
                    ),
              ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            "New Community",
            style: TextStyle(
              color: Color(0xff000000),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ],
          ),
        ),
      );
  }
}
