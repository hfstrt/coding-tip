class NotificationModel {
  final String id;
  final String userId;
  final String senderId;
  final String title;
  final String body;
  final String? icon;
  final Map<String, dynamic>? data;
  final DateTime createdAt;
  final bool isRead;
  final bool isActive;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.senderId,
    required this.title,
    required this.body,
    this.icon,
    this.data,
    required this.createdAt,
    this.isRead = false,
    this.isActive = true,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'senderId': senderId,
      'title': title,
      'body': body,
      'icon': icon,
      'data': data,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
      'isActive': isActive,
    };
  }

  // Create from JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json, String docId) {
    return NotificationModel(
      id: docId,
      userId: json['userId'] ?? '',
      senderId: json['senderId'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      icon: json['icon'],
      data: json['data'] != null ? Map<String, dynamic>.from(json['data']) : null,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      isRead: json['isRead'] ?? false,
      isActive: json['isActive'] ?? true,
    );
  }
}
