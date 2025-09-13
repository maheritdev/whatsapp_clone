import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/CallModel.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  /*IconData _getCallIcon() {
    switch (call.type) {
      case CallType.incoming:
        return Icons.call_received;
      case CallType.outgoing:
        return Icons.call_made;
      case CallType.missed:
        return Icons.call_missed;
    }
  }

  Color _getCallIconColor() {
    switch (call.type) {
      case CallType.missed:
        return Colors.red; // Missed call in red
      default:
        return Colors.green; // Incoming/Outgoing in green
    }
  }

  IconData _getMediaIcon() {
    return call.media == CallMedia.video ? Icons.videocam : Icons.call;
  }*/
  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {
  final List<CallModel> demoCalls = [
    CallModel(
      id: 'c1',
      contactId: 'u1',
      contactName: 'Alice',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.incoming,
      media: CallMedia.audio,
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      durationSeconds: 125,
    ),
    CallModel(
      id: 'c2',
      contactId: 'u2',
      contactName: 'Bob',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.missed,
      media: CallMedia.video,
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 5)),
      durationSeconds: 0,
    ),
    CallModel(
      id: 'c3',
      contactId: 'u3',
      contactName: 'Charlie',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.outgoing,
      media: CallMedia.video,
      timestamp: DateTime.now().subtract(const Duration(days: 15, hours: 3)),
      durationSeconds: 360,
    ),
    CallModel(
      id: 'c4',
      contactId: 'u4',
      contactName: 'Dev Team',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.incoming,
      media: CallMedia.audio,
      timestamp: DateTime.now().subtract(const Duration(days: 30)),
      durationSeconds: 240,
      isArchived: true,
    ),CallModel(
      id: 'c1',
      contactId: 'u1',
      contactName: 'Alice',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.incoming,
      media: CallMedia.audio,
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      durationSeconds: 125,
    ),
    CallModel(
      id: 'c2',
      contactId: 'u2',
      contactName: 'Bob',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.missed,
      media: CallMedia.video,
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 5)),
      durationSeconds: 0,
    ),
    CallModel(
      id: 'c3',
      contactId: 'u3',
      contactName: 'Charlie',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.missed,
      media: CallMedia.video,
      timestamp: DateTime.now().subtract(const Duration(days: 15, hours: 3)),
      durationSeconds: 360,
    ),
    CallModel(
      id: 'c4',
      contactId: 'u4',
      contactName: 'Dev Team',
      avatarUrl:
          "https://images.unsplash.com/photo-1756875519988-e31cfc52ac3a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      type: CallType.missed,
      media: CallMedia.audio,
      timestamp: DateTime.now().subtract(const Duration(days: 30)),
      durationSeconds: 240,
      isArchived: true,
    ),
  ];

  IconData _getCallIcon(CallModel call) {
    switch (call.type) {
      case CallType.incoming:
        return Icons.call_received;
      case CallType.outgoing:
        return Icons.call_made;
      case CallType.missed:
        return Icons.call_received;
    }
  }

  Color _getCallIconColor(CallModel call) {
    switch (call.type) {
      case CallType.missed:
        return Colors.red; // Missed call in red
      default:
        return Colors.green; // Incoming/Outgoing in green
    }
  }

  IconData _getMediaIcon(CallModel call) {
    return call.media == CallMedia.video ? Icons.videocam_outlined : Icons.call_outlined;
  }

  final DateFormat formatter = DateFormat("MMMM d, h:mm a");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Text(
          "Calls",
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Favorites",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 16),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Color(0xff1DAA61),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.favorite,color: Colors.white,),
                    ),
                ),
                Text(
                  "Add to Favorites",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                )
              ],
            ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Text(
              "Recent",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: demoCalls.length,
              itemBuilder: (context, index) {
                return Container(
                  color: Color(0xffFFFFFF),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ListTile(
                      tileColor: Colors.white,
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          demoCalls[index].avatarUrl,
                        ),
                      ),
                      title: Text(demoCalls[index].contactName,
                        style: TextStyle(
                          fontSize: 16,
                          color: demoCalls[index].type == CallType.missed
                              ? Colors.red
                              : Colors.black,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(
                            _getCallIcon(demoCalls[index]),
                            size: 16,
                            color: _getCallIconColor(demoCalls[index]),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            formatter.format(demoCalls[index].timestamp),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        _getMediaIcon(demoCalls[index]), // WhatsApp green
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
