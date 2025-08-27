import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/profile.dart';
import 'package:get/get.dart';

class ProfileService extends GetxService {
  late final FirebaseRepository<ProfileModel> _repo;

  // Reactive list of all profiles
  final profiles = <ProfileModel>[].obs;

  // Cache for quick access
  final profileCache = <String, ProfileModel>{}.obs;

  // Current user profile
  final Rx<ProfileModel?> currentProfile = Rx<ProfileModel?>(null);

  // Loading states
  final isLoading = false.obs;
  final isProfileLoading = false.obs;

  /// Initialize the service
  Future<ProfileService> init() async {
    try {
      _repo = FirebaseRepository<ProfileModel>(
        collectionPath: 'profiles',
        fromMap: (data, id) => ProfileModel.fromMap(data, id),
      );

      // Listen for all profile changes in Firestore
      _repo.streamAll().listen((data) {
        profiles.assignAll(data);

        // Update cache
        for (final profile in data) {
          profileCache[profile.id] = profile;
        }
      });

      return this;
    } catch (e) {
      print('Error initializing ProfileService: $e');
      rethrow;
    }
  }

  // ================== BASIC CRUD OPERATIONS ==================

  /// Create or update a profile
  Future<void> setProfile(ProfileModel profile) async {
    try {
      isLoading.value = true;
      await _repo.set(profile.id, profile.toMap());
      profileCache[profile.id] = profile;

      // Update current profile if it's the same user
      if (currentProfile.value?.id == profile.id) {
        currentProfile.value = profile;
      }
    } catch (e) {
      print('Error setting profile: $e');
      Get.snackbar("Error", "Failed to save profile: $e",
          snackPosition: SnackPosition.BOTTOM);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  /// Create or update a profile (alias method for AuthController compatibility)
  Future<void> createOrUpdateProfile(ProfileModel profile) async {
    await setProfile(profile);
  }

  /// Delete a profile
  Future<void> deleteProfile(String id) async {
    try {
      isLoading.value = true;
      await _repo.delete(id);
      profiles.removeWhere((p) => p.id == id);
      profileCache.remove(id);

      // Clear current profile if it's the deleted one
      if (currentProfile.value?.id == id) {
        currentProfile.value = null;
      }
    } catch (e) {
      print('Error deleting profile: $e');
      Get.snackbar("Error", "Failed to delete profile: $e",
          snackPosition: SnackPosition.BOTTOM);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // ================== READ OPERATIONS ==================

  /// Get profile (checks cache first, then Firestore)
  Future<ProfileModel?> getProfile(String id) async {
    try {
      isProfileLoading.value = true;

      // Check cache first
      if (profileCache.containsKey(id)) {
        return profileCache[id];
      }

      // Fetch from Firestore
      final profile = await _repo.getById(id);
      if (profile != null) {
        profileCache[id] = profile;
      }
      return profile;
    } catch (e) {
      print('Error getting profile: $e');
      return null;
    } finally {
      isProfileLoading.value = false;
    }
  }

  /// Get all profiles
  Future<List<ProfileModel>> getAllProfiles() async {
    try {
      isLoading.value = true;
      return await _repo.getAll();
    } catch (e) {
      print('Error getting all profiles: $e');
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  /// Get public profiles only
  Future<List<ProfileModel>> getPublicProfiles() async {
    try {
      isLoading.value = true;
      return await _repo.queryWhere(field: 'isPublic', isEqualTo: true);
    } catch (e) {
      print('Error getting public profiles: $e');
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  // ================== STREAM OPERATIONS ==================

  /// Stream profile by id
  Stream<ProfileModel?> streamProfile(String id) {
    return _repo.streamById(id);
  }

  /// Stream all profiles
  Stream<List<ProfileModel>> streamAllProfiles() {
    return _repo.streamAll();
  }

  /// Stream public profiles only
  Stream<List<ProfileModel>> streamPublicProfiles() {
    return _repo.streamWhere(field: 'isPublic', isEqualTo: true);
  }

  // ================== USERNAME OPERATIONS ==================

  /// Check if a username already exists
  Future<bool> checkUserNameExists(String userName) async {
    try {
      final results = await _repo.queryWhere(
        field: 'userName',
        isEqualTo: userName,
        limit: 1,
      );
      return results.isNotEmpty;
    } catch (e) {
      print('Error checking username: $e');
      return false;
    }
  }

  /// Get profile by username
  Future<ProfileModel?> getProfileByUsername(String userName) async {
    try {
      final results = await _repo.queryWhere(
        field: 'userName',
        isEqualTo: userName,
        limit: 1,
      );
      return results.isNotEmpty ? results.first : null;
    } catch (e) {
      print('Error getting profile by username: $e');
      return null;
    }
  }

  /// Generate unique username
  Future<String> generateUniqueUserName(String email) async {
    final emailPrefix = email.split('@')[0];
    String baseUserName = "${emailPrefix}@codeTip";
    String userName = baseUserName;

    int count = 1;
    bool exists = await checkUserNameExists(userName);

    // If username exists, append numbers until unique
    while (exists) {
      userName = "${emailPrefix}$count@codeTip";
      exists = await checkUserNameExists(userName);
      count++;
    }
    return userName;
  }

  // ================== SEARCH OPERATIONS ==================

  /// Search profiles by name
  Future<List<ProfileModel>> searchProfilesByName(String searchTerm) async {
    try {
      isLoading.value = true;
      return await _repo.search(
        field: 'name',
        searchTerm: searchTerm,
        limit: 20,
      );
    } catch (e) {
      print('Error searching profiles by name: $e');
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  /// Search profiles by skill
  Future<List<ProfileModel>> searchProfilesBySkill(String skill) async {
    try {
      isLoading.value = true;
      return await _repo.queryArrayContains(
        field: 'skills',
        value: skill,
        limit: 20,
      );
    } catch (e) {
      print('Error searching profiles by skill: $e');
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  /// Search profiles by primary skill
  Future<List<ProfileModel>> searchProfilesByPrimarySkill(String primarySkill) async {
    try {
      isLoading.value = true;
      return await _repo.queryWhere(
        field: 'primarySkill',
        isEqualTo: primarySkill,
        limit: 20,
      );
    } catch (e) {
      print('Error searching profiles by primary skill: $e');
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  // ================== FOLLOWER OPERATIONS ==================

  /// Follow a user
  Future<void> followUser(String currentUserId, String targetUserId) async {
    try {
      final currentUser = await getProfile(currentUserId);
      final targetUser = await getProfile(targetUserId);

      if (currentUser == null || targetUser == null) return;

      // Add to current user's following list
      final updatedFollowing = List<String>.from(currentUser.following ?? []);
      if (!updatedFollowing.contains(targetUserId)) {
        updatedFollowing.add(targetUserId);
        await _repo.update(currentUserId, {'following': updatedFollowing});
      }

      // Add to target user's followers list
      final updatedFollowers = List<String>.from(targetUser.followers ?? []);
      if (!updatedFollowers.contains(currentUserId)) {
        updatedFollowers.add(currentUserId);
        await _repo.update(targetUserId, {'followers': updatedFollowers});
      }
    } catch (e) {
      print('Error following user: $e');
      Get.snackbar("Error", "Failed to follow user: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Unfollow a user
  Future<void> unfollowUser(String currentUserId, String targetUserId) async {
    try {
      final currentUser = await getProfile(currentUserId);
      final targetUser = await getProfile(targetUserId);

      if (currentUser == null || targetUser == null) return;

      // Remove from current user's following list
      final updatedFollowing = List<String>.from(currentUser.following ?? []);
      updatedFollowing.remove(targetUserId);
      await _repo.update(currentUserId, {'following': updatedFollowing});

      // Remove from target user's followers list
      final updatedFollowers = List<String>.from(targetUser.followers ?? []);
      updatedFollowers.remove(currentUserId);
      await _repo.update(targetUserId, {'followers': updatedFollowers});
    } catch (e) {
      print('Error unfollowing user: $e');
      Get.snackbar("Error", "Failed to unfollow user: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Get followers of a user
  Future<List<ProfileModel>> getFollowers(String userId) async {
    try {
      final user = await getProfile(userId);
      if (user?.followers == null || user!.followers!.isEmpty) return [];

      final followers = <ProfileModel>[];
      for (final followerId in user.followers!) {
        final follower = await getProfile(followerId);
        if (follower != null) followers.add(follower);
      }
      return followers;
    } catch (e) {
      print('Error getting followers: $e');
      return [];
    }
  }

  /// Get following of a user
  Future<List<ProfileModel>> getFollowing(String userId) async {
    try {
      final user = await getProfile(userId);
      if (user?.following == null || user!.following!.isEmpty) return [];

      final following = <ProfileModel>[];
      for (final followingId in user.following!) {
        final followingUser = await getProfile(followingId);
        if (followingUser != null) following.add(followingUser);
      }
      return following;
    } catch (e) {
      print('Error getting following: $e');
      return [];
    }
  }

  // ================== SKILL OPERATIONS ==================

  /// Add skill to profile
  Future<void> addSkill(String userId, String skill) async {
    try {
      final user = await getProfile(userId);
      if (user == null) return;

      final updatedSkills = List<String>.from(user.skills);
      if (!updatedSkills.contains(skill)) {
        updatedSkills.add(skill);
        await _repo.update(userId, {'skills': updatedSkills});
      }
    } catch (e) {
      print('Error adding skill: $e');
      Get.snackbar("Error", "Failed to add skill: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Remove skill from profile
  Future<void> removeSkill(String userId, String skill) async {
    try {
      final user = await getProfile(userId);
      if (user == null) return;

      final updatedSkills = List<String>.from(user.skills);
      updatedSkills.remove(skill);
      await _repo.update(userId, {'skills': updatedSkills});
    } catch (e) {
      print('Error removing skill: $e');
      Get.snackbar("Error", "Failed to remove skill: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Update primary skill
  Future<void> updatePrimarySkill(String userId, String primarySkill) async {
    try {
      await _repo.update(userId, {'primarySkill': primarySkill});
    } catch (e) {
      print('Error updating primary skill: $e');
      Get.snackbar("Error", "Failed to update primary skill: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ================== PROFILE PICTURE OPERATIONS ==================

  /// Update profile picture
  Future<void> updateProfilePicture(String userId, String profilePicUrl) async {
    try {
      await _repo.update(userId, {'profilePic': profilePicUrl});
    } catch (e) {
      print('Error updating profile picture: $e');
      Get.snackbar("Error", "Failed to update profile picture: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ================== PRIVACY SETTINGS ==================

  /// Update privacy settings
  Future<void> updatePrivacySettings(String userId, {
    bool? isPublic,
    bool? showOnlineStatus,
    bool? allowNotification,
    bool? allowAnyoneMessage,
  }) async {
    try {
      final updateData = <String, dynamic>{};

      if (isPublic != null) updateData['isPublic'] = isPublic;
      if (showOnlineStatus != null) updateData['showOnlineStatus'] = showOnlineStatus;
      if (allowNotification != null) updateData['allowNotification'] = allowNotification;
      if (allowAnyoneMessage != null) updateData['allowAnyoneMessage'] = allowAnyoneMessage;

      if (updateData.isNotEmpty) {
        await _repo.update(userId, updateData);
      }
    } catch (e) {
      print('Error updating privacy settings: $e');
      Get.snackbar("Error", "Failed to update privacy settings: $e",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ================== CACHE MANAGEMENT ==================

  /// Clear cache
  void clearCache() {
    profileCache.clear();
    profiles.clear();
    currentProfile.value = null;
  }

  /// Refresh cache for specific profile
  Future<void> refreshProfile(String userId) async {
    try {
      profileCache.remove(userId);
      await getProfile(userId);
    } catch (e) {
      print('Error refreshing profile: $e');
    }
  }

  // ================== UTILITY METHODS ==================

  /// Check if user is following another user
  bool isFollowing(String currentUserId, String targetUserId) {
    final currentUser = profileCache[currentUserId];
    return currentUser?.following?.contains(targetUserId) ?? false;
  }

  /// Get follower count
  int getFollowerCount(String userId) {
    final user = profileCache[userId];
    return user?.followers?.length ?? 0;
  }

  /// Get following count
  int getFollowingCount(String userId) {
    final user = profileCache[userId];
    return user?.following?.length ?? 0;
  }

  /// Set current profile
  void setCurrentProfile(ProfileModel? profile) {
    currentProfile.value = profile;
    if (profile != null) {
      profileCache[profile.id] = profile;
    }
  }

  @override
  void onClose() {
    clearCache();
    super.onClose();
  }
}
