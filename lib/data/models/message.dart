
enum MessageStatus { sent, delivered, read }

class Message {
  final String id;
  final String senderId;
  final String senderName;
  final String lastMessage;
  final DateTime time;
  final String avatarUrl;
  final MessageStatus status;

  Message({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.status = MessageStatus.sent,
  });

  /// Convert enum to string for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senderId': senderId,
      'senderName': senderName,
      'lastMessage': lastMessage,
      'time': time.toIso8601String(),
      'avatarUrl': avatarUrl,
      'status': status.toString().split('.').last,
    };
  }

  /// Convert back from map
  factory Message.fromMap(Map<String, dynamic> map, String docId) {
    return Message(
      id: docId,
      senderId: map['senderId'] ?? '',
      senderName: map['senderName'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      time: DateTime.tryParse(map['time'] ?? '') ?? DateTime.now(),
      avatarUrl: map['avatarUrl'] ?? '',
      status: MessageStatus.values.firstWhere(
            (e) => e.toString().split('.').last == map['status'],
        orElse: () => MessageStatus.sent,
      ),
    );
  }
}
