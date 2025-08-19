
import 'package:coding_tip/features/post_view/screen/settings/privacy_card_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'about_screen.dart';
import 'appearance_screen.dart';
import 'help_support.dart';
import 'language_screen.dart';
import 'notification_screen.dart';

mixin ValidationMixin {
  String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) return 'Username cannot be empty';
    if (value.length < 3) return 'At least 3 characters';
    final valid = RegExp(r'^[a-zA-Z0-9_\.]+$').hasMatch(value);
    if (!valid) return 'Only letters, numbers, _ and . allowed';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email cannot be empty';
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
    if (!valid) return 'Enter a valid email';
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return null; // optional
    final valid = RegExp(r'^[0-9+\-()\s]{7,}$').hasMatch(value);
    if (!valid) return 'Enter a valid phone number';
    return null;
  }
}

mixin ThemeMixin {
  final themeMode = ThemeMode.system.obs;

  void setThemeMode(ThemeMode mode) => themeMode.value = mode;

  ThemeData get lightRed => ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorSchemeSeed: Colors.indigo,
  );

  ThemeData get darkRed => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorSchemeSeed: Colors.indigo,
  );
}

mixin ResponsiveMixin {
  bool isPhone(BuildContext context) => MediaQuery.of(context).size.width < 600;
  bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1024;
  bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1024;

  double gridColumnWidth(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w >= 1200) return 520;
    if (w >= 900) return 480;
    if (w >= 600) return 520;
    return w; // phones use full width
  }
}

// --------------------------- CONTROLLER --------------------------------

class SettingsController extends GetxController with ThemeMixin, ValidationMixin {

  // Privacy & Safety
  final isPrivate = false.obs;
  final twoFactor = true.obs;
  final blockedCount = 3.obs;

  // Notifications
  final pushLikes = true.obs;
  final pushComments = true.obs;
  final pushNewFollowers = true.obs;
  final emailDigest = false.obs;
  final contentForYou = true.obs;

  // Appearance
  final fontScale = 1.0.obs; // 0.8..1.4

  // Playback & Downloads (YouTube-like)
  final autoplayNext = true.obs;
  final dataSaver = false.obs;
  final videoQuality = 'Auto'.obs; // Auto, 144p, 360p, 720p, 1080p

  // Language & Region
  final language = 'English'.obs;
  final region = 'India'.obs;

  // Version
  final appVersion = '1.0.0';

  // Helpers
  final formKey = GlobalKey<FormState>();

  void logout() {
    Get.dialog(AlertDialog(
      title: const Text('Logout?'),
      content: const Text('Are you sure you want to logout?'),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            Get.back();
            Get.snackbar('Logged out', 'You have been logged out');
          },
          child: const Text('Logout'),
        )
      ],
    ));
  }

  void deleteAccount() {
    Get.dialog(AlertDialog(
      title: const Text('Delete account?'),
      content: const Text(
          'This will permanently delete your account and data. This action cannot be undone.'),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        FilledButton.tonal(
          onPressed: () {
            Get.back();
            Get.snackbar('Account deleted', 'Sorry to see you go.');
          },
          child: const Text('Delete'),
        )
      ],
    ));
  }

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('Error', 'Could not open link');
    }
  }
}

// ----------------------------- APP -------------------------------------

// void main() {
//   Get.put(SettingsController());
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final c = Get.find<SettingsController>();
//     return Obx(() => GetMaterialApp(
//       title: 'Settings Demo',
//       debugShowCheckedModeBanner: false,
//       theme: c.lightRed,
//       darkTheme: c.darkRed,
//       themeMode: c.themeMode.value,
//       home: const SettingsScreen(),
//     ));
//   }
// }


class SettingsScreen extends StatelessWidget with ResponsiveMixin {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    final width = gridColumnWidth(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final twoCol = constraints.maxWidth >= 980; // desktop-like
          final content = _buildSections(context, width);
          if (!twoCol) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(children: content),
            );
          }
          // 2-column grid on wide screens
          final left = <Widget>[];
          final right = <Widget>[];
          for (int i = 0; i < content.length; i++) {
            (i % 2 == 0 ? left : right).add(content[i]);
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: width, child: Column(children: left)),
                const SizedBox(width: 16),
                SizedBox(width: width, child: Column(children: right)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Obx(() => _BottomBar(
        themeMode: c.themeMode.value,
        onThemeChanged: c.setThemeMode,
      )),
    );
  }

  List<Widget> _buildSections(BuildContext context, double cardWidth) {
    return [
      _AccountCard(width: cardWidth),
      PrivacyCard(width: cardWidth),
      NotificationsCard(width: cardWidth),
      AppearanceCard(width: cardWidth),
      // _PlaybackDownloadsCard(width: cardWidth),
      LanguageRegionCard(width: cardWidth),
      HelpSupportCard(width: cardWidth),
      AboutCard(width: cardWidth),
      DangerZoneCard(width: cardWidth),
    ];
  }
}

 class CardShell extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final double width;
  const CardShell({required this.title, required this.children, required this.width});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountCard extends StatefulWidget {
  final double width;
  const _AccountCard({required this.width});
  @override
  State<_AccountCard> createState() => _AccountCardState();
}

class _AccountCardState extends State<_AccountCard> {


  @override
  Widget build(BuildContext context) {
    return CardShell(
      title: 'Account',
      width: widget.width,
      children: [
        const SizedBox(height: 16),
        Form(
          child: Column(children: [
            const SizedBox(height: 12,width: 400,),
            OutlinedButton.icon(
              onPressed: () => Get.snackbar('Change Password', 'Password change flow started'),
              icon: const Icon(Icons.lock_reset),
              label: const Text('Change Password'),
            )
          ]),
        )
      ],
    );
  }
}



class DangerZoneCard extends StatelessWidget {
  final double width;
  const DangerZoneCard({super.key, required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'Danger Zone',
      width: width,
      children: [
        FilledButton.tonal(
          onPressed: c.logout,
          child: const Text('Logout'),
        ),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: c.deleteAccount,
          icon: const Icon(Icons.delete_forever),
          label: const Text('Delete account'),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  final ThemeMode themeMode;
  final void Function(ThemeMode) onThemeChanged;
  const _BottomBar({required this.themeMode, required this.onThemeChanged});
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            const Icon(Icons.settings_outlined),
            const SizedBox(width: 8),
            const Text('Settings'),
            const Spacer(),
            const Text('Theme:'),
            const SizedBox(width: 8),
            DropdownButtonHideUnderline(
              child: DropdownButton<ThemeMode>(
                value: themeMode,
                onChanged: (m) => onThemeChanged(m ?? ThemeMode.system),
                items: const [
                  DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                  DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                  DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
