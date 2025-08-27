import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/data/service/profile_service.dart';
import 'package:coding_tip/data/models/profile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find<ProfileController>();

  final ProfileService _profileService = Get.find<ProfileService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Observable current profile
  final Rx<ProfileModel?> currentProfile = Rx<ProfileModel?>(null);

  // Loading states
  final isLoading = false.obs;
  final isUpdating = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentProfile();
    _listenToProfileChanges();
  }

  /// Load current user's profile
  Future<void> _loadCurrentProfile() async {
    try {
      isLoading.value = true;
      final currentUser = _auth.currentUser;

      if (currentUser != null) {
        final profile = await _profileService.getProfile(currentUser.uid);
        currentProfile.value = profile;
        _profileService.setCurrentProfile(profile);
      }
    } catch (e) {
      print('Error loading current profile: $e');
      Get.snackbar(
        "Error",
        "Failed to load profile: $e",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Listen to real-time profile changes
  void _listenToProfileChanges() {
    final currentUser = _auth.currentUser;
    if (currentUser != null) {
      _profileService
          .streamProfile(currentUser.uid)
          .listen(
            (profile) {
              currentProfile.value = profile;
              _profileService.setCurrentProfile(profile);
            },
            onError: (error) {
              print('Error listening to profile changes: $error');
            },
          );
    }
  }

  /// Get current user ID
  String? get currentUserId => _auth.currentUser?.uid;

  /// Check if profile is loaded
  bool get hasProfile => currentProfile.value != null;

  /// Get profile name
  String get profileName => currentProfile.value?.name ?? 'Unknown';

  /// Get profile email
  String get profileEmail => currentProfile.value?.email ?? '';

  /// Get profile username
  String get profileUserName => currentProfile.value?.userName ?? '';

  /// Get profile picture URL
  String? get profilePicture => currentProfile.value?.profilePic;

  /// Get profile description
  String? get profileDescription => currentProfile.value?.description;

  /// Get primary skill
  String? get primarySkill => currentProfile.value?.primarySkill;

  /// Get skills list
  List<String> get skills => currentProfile.value?.skills ?? [];

  /// Get followers count
  int get followersCount => currentProfile.value?.followers?.length ?? 0;

  /// Get following count
  int get followingCount => currentProfile.value?.following?.length ?? 0;

  /// Get posts count (you can make this dynamic later)
  int get postsCount => currentProfile.value?.postIds?.length ?? 0;

  /// Check if profile is public
  bool get isPublicProfile => currentProfile.value?.isPublic ?? true;

  /// Refresh current profile
  Future<void> refreshProfile() async {
    if (currentUserId != null) {
      await _profileService.refreshProfile(currentUserId!);
      await _loadCurrentProfile();
    }
  }

  /// Update profile information
  Future<void> updateProfile({
    String? name,
    String? description,
    String? primarySkill,
    List<String>? skills,
    String? profilePic,
  }) async {
    try {
      if (currentProfile.value == null) return;

      isUpdating.value = true;

      final updatedProfile = ProfileModel(
        id: currentProfile.value!.id,
        name: name ?? currentProfile.value!.name,
        email: currentProfile.value!.email,
        userName: currentProfile.value!.userName,
        description: description ?? currentProfile.value!.description,
        primarySkill: primarySkill ?? currentProfile.value!.primarySkill,
        isPublic: currentProfile.value!.isPublic,
        showOnlineStatus: currentProfile.value!.showOnlineStatus,
        allowNotification: currentProfile.value!.allowNotification,
        allowAnyoneMessage: currentProfile.value!.allowAnyoneMessage,
        skills: skills ?? currentProfile.value!.skills,
        profilePic: profilePic ?? currentProfile.value!.profilePic,
        postIds: currentProfile.value!.postIds,
        followers: currentProfile.value!.followers,
        following: currentProfile.value!.following,
      );

      await _profileService.setProfile(updatedProfile);
      currentProfile.value = updatedProfile;

      Get.snackbar(
        "Success",
        "Profile updated successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error updating profile: $e');
      Get.snackbar(
        "Error",
        "Failed to update profile: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isUpdating.value = false;
    }
  }

  /// Update profile picture
  Future<void> updateProfilePicture(String profilePicUrl) async {
    if (currentUserId != null) {
      await _profileService.updateProfilePicture(currentUserId!, profilePicUrl);
    }
  }

  /// Add skill to profile
  Future<void> addSkill(String skill) async {
    if (currentUserId != null) {
      await _profileService.addSkill(currentUserId!, skill);
    }
  }

  /// Remove skill from profile
  Future<void> removeSkill(String skill) async {
    if (currentUserId != null) {
      await _profileService.removeSkill(currentUserId!, skill);
    }
  }

  /// Update privacy settings
  Future<void> updatePrivacySettings({
    bool? isPublic,
    bool? showOnlineStatus,
    bool? allowNotification,
    bool? allowAnyoneMessage,
  }) async {
    if (currentUserId != null) {
      await _profileService.updatePrivacySettings(
        currentUserId!,
        isPublic: isPublic,
        showOnlineStatus: showOnlineStatus,
        allowNotification: allowNotification,
        allowAnyoneMessage: allowAnyoneMessage,
      );
    }
  }

  /// Get profile by ID (for viewing other profiles)
  Future<ProfileModel?> getProfileById(String userId) async {
    return await _profileService.getProfile(userId);
  }

  /// Follow a user
  Future<void> followUser(String targetUserId) async {
    if (currentUserId != null) {
      await _profileService.followUser(currentUserId!, targetUserId);
    }
  }

  /// Unfollow a user
  Future<void> unfollowUser(String targetUserId) async {
    if (currentUserId != null) {
      await _profileService.unfollowUser(currentUserId!, targetUserId);
    }
  }

  /// Check if current user is following target user
  bool isFollowing(String targetUserId) {
    return _profileService.isFollowing(currentUserId ?? '', targetUserId);
  }

  /// Get followers list
  Future<List<ProfileModel>> getFollowers() async {
    if (currentUserId != null) {
      return await _profileService.getFollowers(currentUserId!);
    }
    return [];
  }

  /// Get following list
  Future<List<ProfileModel>> getFollowing() async {
    if (currentUserId != null) {
      return await _profileService.getFollowing(currentUserId!);
    }
    return [];
  }

  /// Search profiles by name
  Future<List<ProfileModel>> searchProfiles(String searchTerm) async {
    return await _profileService.searchProfilesByName(searchTerm);
  }

  /// Get public profiles
  Future<List<ProfileModel>> getPublicProfiles() async {
    return await _profileService.getPublicProfiles();
  }

  @override
  void onClose() {
    // Clean up if needed
    super.onClose();
  }
}
