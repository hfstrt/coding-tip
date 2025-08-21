import 'package:coding_tip/features/setting/controller/setting_controller.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:coding_tip/utils/colors.dart';
import 'package:coding_tip/utils/sizes.dart';
import 'package:coding_tip/utils/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(mediumPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Section
            _buildSectionHeader('Account & Profile'),
            _buildSettingsCard([
              _buildSwitchTile(
                icon: Icons.public,
                title: 'Public Profile',
                subtitle: 'Make your profile visible to everyone',
                value: controller.isProfilePublic,
                onChanged: (val) => controller.isProfilePublic.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.online_prediction,
                title: 'Show Online Status',
                subtitle: 'Let others see when you\'re active',
                value: controller.showOnlineStatus,
                onChanged: (val) => controller.showOnlineStatus.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.message,
                title: 'Messages from Anyone',
                subtitle: 'Allow messages from non-connections',
                value: controller.allowMessagesFromAnyone,
                onChanged: (val) => controller.allowMessagesFromAnyone.value = val,
              ),
            ]),

            const SizedBox(height: 24),

            // Appearance Section
            _buildSectionHeader('Appearance'),
            _buildSettingsCard([
              GetBuilder<ThemeController>(
                builder: (themeCtrl) => ListTile(
                  leading: Icon(
                    themeCtrl.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: const Text('Dark Mode'),
                  subtitle: Text(themeCtrl.isDarkMode ? 'Dark theme enabled' : 'Light theme enabled'),
                  trailing: Switch(
                    value: themeCtrl.isDarkMode,
                    onChanged: (val) => themeCtrl.toggleTheme(),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
            ]),

            const SizedBox(height: 24),

            // Notifications Section
            _buildSectionHeader('Notifications'),
            _buildSettingsCard([
              _buildSwitchTile(
                icon: Icons.notifications,
                title: 'Push Notifications',
                subtitle: 'Receive push notifications on your device',
                value: controller.pushNotifications,
                onChanged: (val) => controller.pushNotifications.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.email,
                title: 'Email Notifications',
                subtitle: 'Get updates via email',
                value: controller.emailNotifications,
                onChanged: (val) => controller.emailNotifications.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.favorite,
                title: 'Likes & Reactions',
                subtitle: 'When someone likes your posts',
                value: controller.likeNotifications,
                onChanged: (val) => controller.likeNotifications.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.comment,
                title: 'Comments',
                subtitle: 'When someone comments on your posts',
                value: controller.commentNotifications,
                onChanged: (val) => controller.commentNotifications.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.person_add,
                title: 'New Followers',
                subtitle: 'When someone follows you',
                value: controller.followNotifications,
                onChanged: (val) => controller.followNotifications.value = val,
              ),
            ]),

            const SizedBox(height: 24),

            // Video & Content Section
            _buildSectionHeader('Video & Content'),
            _buildSettingsCard([
              _buildSwitchTile(
                icon: Icons.play_circle_filled,
                title: 'Autoplay Videos',
                subtitle: 'Videos start playing automatically',
                value: controller.autoplayVideos,
                onChanged: (val) => controller.autoplayVideos.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.hd,
                title: 'HD Video by Default',
                subtitle: 'Play videos in high quality',
                value: controller.hdVideoDefault,
                onChanged: (val) => controller.hdVideoDefault.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.data_usage,
                title: 'Data Saver Mode',
                subtitle: 'Use less data for videos and images',
                value: controller.dataSaverMode,
                onChanged: (val) => controller.dataSaverMode.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.wifi,
                title: 'Download over WiFi only',
                subtitle: 'Only download content when connected to WiFi',
                value: controller.downloadOverWifiOnly,
                onChanged: (val) => controller.downloadOverWifiOnly.value = val,
              ),
            ]),

            const SizedBox(height: 24),

            // Privacy Section
            _buildSectionHeader('Privacy & Security'),
            _buildSettingsCard([
              _buildSwitchTile(
                icon: Icons.visibility,
                title: 'Profile View History',
                subtitle: 'Let others see that you viewed their profile',
                value: controller.showProfileViews,
                onChanged: (val) => controller.showProfileViews.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.local_offer,
                title: 'Allow Tagging',
                subtitle: 'Others can tag you in posts and comments',
                value: controller.allowTagging,
                onChanged: (val) => controller.allowTagging.value = val,
              ),
              _buildSwitchTile(
                icon: Icons.done_all,
                title: 'Read Receipts',
                subtitle: 'Share when you\'ve read messages',
                value: controller.shareReadReceipts,
                onChanged: (val) => controller.shareReadReceipts.value = val,
              ),
            ]),

            const SizedBox(height: 24),

            // Support & About Section
            _buildSectionHeader('Support & About'),
            _buildSettingsCard([
              _buildActionTile(
                icon: Icons.help_outline,
                title: 'Help Center',
                subtitle: 'Get help and support',
                onTap: () => SnackBarHelper.showMessage('Help Center', 'Opening help center...'),
              ),
              _buildActionTile(
                icon: Icons.feedback,
                title: 'Send Feedback',
                subtitle: 'Share your thoughts with us',
                onTap: () => SnackBarHelper.showMessage('Feedback', 'Opening feedback form...'),
              ),
              _buildActionTile(
                icon: Icons.star_rate,
                title: 'Rate App',
                subtitle: 'Rate us on the app store',
                onTap: () => SnackBarHelper.showMessage('Rate App', 'Opening app store...'),
              ),
              _buildActionTile(
                icon: Icons.info_outline,
                title: 'About',
                subtitle: 'Version ${controller.appVersion}',
                onTap: () => SnackBarHelper.showMessage('About', 'Version ${controller.appVersion}'),
              ),
            ]),

            const SizedBox(height: 24),

            // Storage & Cache Section
            _buildSectionHeader('Storage & Cache'),
            _buildSettingsCard([
              _buildActionTile(
                icon: Icons.storage,
                title: 'Storage Usage',
                subtitle: 'See how much space the app uses',
                onTap: () => SnackBarHelper.showMessage('Storage', 'App uses 245 MB'),
              ),
              _buildActionTile(
                icon: Icons.cleaning_services,
                title: 'Clear Cache',
                subtitle: 'Free up space by clearing cached data',
                onTap: controller.clearCache,
              ),
            ]),

            const SizedBox(height: 24),

            // Account Actions Section
            _buildSectionHeader('Account Actions'),
            _buildSettingsCard([
              _buildActionTile(
                icon: Icons.logout,
                title: 'Logout',
                subtitle: 'Sign out of your account',
                onTap: controller.logout,
                textColor: Colors.orange,
              ),
              _buildActionTile(
                icon: Icons.delete_forever,
                title: 'Delete Account',
                subtitle: 'Permanently delete your account',
                onTap: controller.deleteAccount,
                textColor: Colors.red,
              ),
            ]),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(
      elevation: 1,
      shadowColor: ThemeController.instance.isDarkMode ? Colors.white : darkRed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(mediumBorderRadius),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required RxBool value,
    required Function(bool) onChanged,
  }) {
    return Obx(() => ListTile(
      leading: Icon(icon, color: Get.theme.colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600])),
      trailing: Switch(
        value: value.value,
        onChanged: onChanged,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ));
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: textColor ?? Get.theme.colorScheme.primary,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600])),
      trailing: const Icon(Icons.chevron_right),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      onTap: onTap,
    );
  }
}