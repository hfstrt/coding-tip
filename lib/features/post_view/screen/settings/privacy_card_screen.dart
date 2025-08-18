
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';

class PrivacyCard extends StatelessWidget {
  final double width;
  const PrivacyCard({required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'Privacy & Safety',
      width: width,
      children: [
        Obx(() => SwitchListTile(
          title: const Text('Private account'),
          subtitle: const Text('Only approved followers can see your content'),
          value: c.isPrivate.value,
          onChanged: (v) => c.isPrivate.value = v,
        )),
        Obx(() => SwitchListTile(
          title: const Text('Two-factor authentication'),
          subtitle: const Text('Extra security during login'),
          value: c.twoFactor.value,
          onChanged: (v) => c.twoFactor.value = v,
        )),
        Obx(() => ListTile(
          title: const Text('Blocked accounts'),
          subtitle: Text('${c.blockedCount.value} blocked'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Get.snackbar('Blocked', 'Manage blocked users'),
        )),
      ],
    );
  }
}
