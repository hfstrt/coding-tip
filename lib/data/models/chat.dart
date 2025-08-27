import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String senderId;
  final String message;
  final DateTime time;

  ChatMessage({
    required this.senderId,
    required this.message,
    required this.time,
  });

  /// Convert model to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'message': message,
      'time': Timestamp.fromDate(time),
    };
  }

  /// Create model from Firestore Document
  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      senderId: map['senderId'] ?? '',
      message: map['message'] ?? '',
      time: (map['time'] as Timestamp).toDate(),
    );
  }

  /// Create model from Firestore Snapshot
  factory ChatMessage.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatMessage.fromMap(data);
  }
}
