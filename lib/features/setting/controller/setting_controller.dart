

import 'package:flutter/material.dart';

import '../../../app_importer.dart';

class SettingsController extends GetxController {
  // Account & Profile
  final isProfilePublic = true.obs;
  final showOnlineStatus = true.obs;
  final allowMessagesFromAnyone = false.obs;

  // Notifications
  final pushNotifications = true.obs;
  final emailNotifications = true.obs;
  final likeNotifications = true.obs;
  final commentNotifications = true.obs;
  final followNotifications = true.obs;
  final messageNotifications = true.obs;
  final postUpdates = true.obs;

  // Video & Content
  final autoplayVideos = true.obs;
  final hdVideoDefault = false.obs;
  final dataSaverMode = false.obs;
  final downloadOverWifiOnly = true.obs;

  // Privacy
  final showProfileViews = true.obs;
  final allowTagging = true.obs;
  final shareReadReceipts = true.obs;

  // App Version
  final appVersion = '2.1.0';

  // Actions
  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              // Handle logout logic here
              Get.snackbar('Success', 'Logged out successfully');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void clearCache() {
    Get.dialog(
      AlertDialog(
        title: const Text('Clear Cache'),
        content: const Text('This will clear all cached data to free up space.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar('Success', 'Cache cleared successfully');
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void deleteAccount() {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'This action cannot be undone. Your profile, posts, and all data will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar('Account Deleted', 'We\'re sorry to see you go');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
