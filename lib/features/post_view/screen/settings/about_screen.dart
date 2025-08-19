

import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';

class AboutCard extends StatelessWidget {
  final double width;
  const AboutCard({required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'About',
      width: width,
      children: [
        ListTile(
          title: const Text('App version'),
          subtitle: Text(c.appVersion),
        ),
        ListTile(
          title: const Text('Terms of Service'),
          trailing: const Icon(Icons.open_in_new),
          onTap: () => c.openUrl('https://www.linkedin.com/legal/user-agreement'),
        ),
        ListTile(
          title: const Text('Privacy Policy'),
          trailing: const Icon(Icons.open_in_new),
          onTap: () => c.openUrl('https://privacy.linkedin.com/policy'),
        ),
      ],
    );
  }
}
