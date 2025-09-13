class ChatModel {

  final String id;
  final String name;
  final String lastMessage;
  final DateTime time;
  final String avatarUrl;
  final int unreadCount;
  final bool isGroup;
  final bool isMuted;
  final bool isPinned;

  ChatModel({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isGroup = false,
    this.isMuted = false,
    this.isPinned = false,
  });
}