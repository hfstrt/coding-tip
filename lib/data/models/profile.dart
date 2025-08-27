class ProfileModel {
  String id;
  String name;
  String email;
  String userName;
  String? description;
  String? primarySkill;
  bool isPublic;
  bool showOnlineStatus;
  bool allowNotification;
  bool allowAnyoneMessage;
  List<String> skills;
  String? profilePic;
  List<String>? postIds;
  List<String>? followers;
  List<String>? following;

  ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.userName,
    this.description,
    this.primarySkill,
    this.isPublic = true,
    this.showOnlineStatus = true,
    this.allowNotification = true,
    this.allowAnyoneMessage = true,
    this.skills = const [],
    this.profilePic,
    this.postIds,
    this.followers,
    this.following,
  });

  /// Convert Firestore document to Model
  factory ProfileModel.fromMap(Map<String, dynamic> map, String documentId) {
    return ProfileModel(
      id: documentId,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      userName: map['userName'] ?? '',
      description: map['description'],
      primarySkill: map['primarySkill'],
      isPublic: map['isPublic'] ?? true,
      showOnlineStatus: map['showOnlineStatus'] ?? true,
      allowNotification: map['allowNotification'] ?? true,
      allowAnyoneMessage: map['allowAnyoneMessage'] ?? true,
      skills: List<String>.from(map['skills'] ?? []),
      profilePic: map['profilePic'],
      postIds: map['postIds'] != null ? List<String>.from(map['postIds']) : [],
      followers: map['followers'] != null ? List<String>.from(map['followers']) : [],
      following: map['following'] != null ? List<String>.from(map['following']) : [],
    );
  }

  /// Convert Model to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'userName': userName,
      'description': description,
      'primarySkill': primarySkill,
      'isPublic': isPublic,
      'showOnlineStatus': showOnlineStatus,
      'allowNotification': allowNotification,
      'allowAnyoneMessage': allowAnyoneMessage,
      'skills': skills,
      'profilePic': profilePic,
      'postIds': postIds ?? [],
      'followers': followers ?? [],
      'following': following ?? [],
    };
  }
}
