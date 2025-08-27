import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  String id;          // comment id
  String userId;      // who commented
  String text;        // comment text
  DateTime createdAt;
  List<String> likes; // userIds of people who liked the comment
  List<CommentModel> replies; // nested replies

  CommentModel({
    required this.id,
    required this.userId,
    required this.text,
    required this.createdAt,
    this.likes = const [],
    this.replies = const [],
  });

  factory CommentModel.fromMap(Map<String, dynamic> map, String docId) {
    return CommentModel(
      id: docId,
      userId: map['userId'] ?? '',
      text: map['text'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      likes: List<String>.from(map['likes'] ?? []),
      replies: (map['replies'] as List<dynamic>?)
          ?.map((e) => CommentModel.fromMap(e, e['id']))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'text': text,
      'createdAt': createdAt,
      'likes': likes,
      'replies': replies.map((e) => e.toMap()).toList(),
    };
  }
}
