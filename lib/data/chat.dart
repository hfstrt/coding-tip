class ChatMessage {
  final String senderId;
  final String message;
  final DateTime time;

  ChatMessage({
    required this.senderId,
    required this.message,
    required this.time,
  });
}
