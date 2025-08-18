
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';

class HelpSupportCard extends StatelessWidget {
  final double width;
  const HelpSupportCard({required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'Help & Support',
      width: width,
      children: [
        ListTile(
          title: const Text('Help Center'),
          trailing: const Icon(Icons.open_in_new),
          onTap: () => c.openUrl('https://support.google.com/youtube/'),
        ),
        ListTile(
          title: const Text('Report a problem'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Get.snackbar('Report', 'Open report a problem'),
        ),
      ],
    );
  }
}