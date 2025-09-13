enum UpdateType {
  image,
  video,
  text,
}

class UpdateModel {
  final String id; // unique id for update
  final String userId; // user who posted
  final String userName;
  final String avatarUrl;
  final UpdateType type;
  final String contentUrl; // image/video/text content
  final String? caption;
  final DateTime timestamp;
  final bool isViewed; // whether the current user viewed it
  final bool isMuted; // if the user muted this contact’s updates

  UpdateModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.avatarUrl,
    required this.type,
    required this.contentUrl,
    this.caption,
    required this.timestamp,
    this.isViewed = false,
    this.isMuted = false,
  });
}