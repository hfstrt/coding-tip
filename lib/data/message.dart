class Message {
  final String id;
  final String senderName;
  final String lastMessage;
  final DateTime time;
  final bool isUnread;
  final String avatarUrl;
  final String senderId;

  Message( {
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.lastMessage,
    required this.time,
    this.isUnread = false,
    required this.avatarUrl,
  });
}
