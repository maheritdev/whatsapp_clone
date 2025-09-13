class CallModel {
  final String id;
  final String contactId;
  final String contactName;
  final String avatarUrl;
  final CallType type;
  final CallMedia media;
  final DateTime timestamp;
  final int durationSeconds;
  final bool isArchived;
  final bool isBlocked;

  CallModel({
    required this.id,
    required this.contactId,
    required this.contactName,
    required this.avatarUrl,
    required this.type,
    required this.media,
    required this.timestamp,
    this.durationSeconds = 0,
    this.isArchived = false,
    this.isBlocked = false,
  });
}


enum CallType {
  incoming,
  outgoing,
  missed,
}

enum CallMedia {
  audio,
  video,
}