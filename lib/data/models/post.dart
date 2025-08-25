import 'package:coding_tip/data/models/comment.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  String id;
  String userId;
  String text;
  String? imageUrl;
  String? videoUrl;
  String? pdfUrl;

  // Styling
  String textColor;
  String bgColor;
  double fontSize;
  String fontFamily;
  String textAlign;

  // Privacy
  String privacy;

  // Meta
  DateTime createdAt;
  bool isMediaSelected;

  // Engagement
  int views;
  int shares;
  int likes;
  int commentsCount;

  // Nested comments (optional, if you want inline fetching)
  List<CommentModel> comments;

  PostModel({
    required this.id,
    required this.userId,
    required this.text,
    this.imageUrl,
    this.videoUrl,
    this.pdfUrl,
    required this.textColor,
    required this.bgColor,
    required this.fontSize,
    required this.fontFamily,
    required this.textAlign,
    required this.privacy,
    required this.createdAt,
    this.isMediaSelected = false,
    this.views = 0,
    this.shares = 0,
    this.likes = 0,
    this.commentsCount = 0,
    this.comments = const [],
  });

  factory PostModel.fromMap(Map<String, dynamic> map, String docId) {
    return PostModel(
      id: docId,
      userId: map['userId'] ?? '',
      text: map['text'] ?? '',
      imageUrl: map['imageUrl'],
      videoUrl: map['videoUrl'],
      pdfUrl: map['pdfUrl'],
      textColor: map['textColor'] ?? '#000000',
      bgColor: map['bgColor'] ?? '#FFFFFF',
      fontSize: (map['fontSize'] ?? 18).toDouble(),
      fontFamily: map['fontFamily'] ?? 'Roboto',
      textAlign: map['textAlign'] ?? 'left',
      privacy: map['privacy'] ?? 'Public',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isMediaSelected: map['isMediaSelected'] ?? false,
      views: map['views'] ?? 0,
      shares: map['shares'] ?? 0,
      likes: map['likes'] ?? 0,
      commentsCount: map['commentsCount'] ?? 0,
      comments: (map['comments'] as List<dynamic>?)
          ?.map((e) => CommentModel.fromMap(e, e['id']))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'text': text,
      'imageUrl': imageUrl,
      'videoUrl': videoUrl,
      'pdfUrl': pdfUrl,
      'textColor': textColor,
      'bgColor': bgColor,
      'fontSize': fontSize,
      'fontFamily': fontFamily,
      'textAlign': textAlign,
      'privacy': privacy,
      'createdAt': createdAt,
      'isMediaSelected': isMediaSelected,
      'views': views,
      'shares': shares,
      'likes': likes,
      'commentsCount': commentsCount,
      'comments': comments.map((e) => e.toMap()).toList(),
    };
  }
}
