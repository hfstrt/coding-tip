
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';

class NotificationsCard extends StatelessWidget {
  final double width;
  const NotificationsCard({required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'Notifications',
      width: width,
      children: [
        Obx(() => SwitchListTile(
          title: const Text('Likes'),
          value: c.pushLikes.value,
          onChanged: (v) => c.pushLikes.value = v,
        )),
        Obx(() => SwitchListTile(
          title: const Text('Comments'),
          value: c.pushComments.value,
          onChanged: (v) => c.pushComments.value = v,
        )),
        Obx(() => SwitchListTile(
          title: const Text('New followers'),
          value: c.pushNewFollowers.value,
          onChanged: (v) => c.pushNewFollowers.value = v,
        )),
        const Divider(),
        Obx(() => SwitchListTile(
          title: const Text('Email digest'),
          subtitle: const Text('Weekly summary to your inbox'),
          value: c.emailDigest.value,
          onChanged: (v) => c.emailDigest.value = v,
        )),
        Obx(() => SwitchListTile(
          title: const Text('More from creators like this'),
          value: c.contentForYou.value,
          onChanged: (v) => c.contentForYou.value = v,
        )),
      ],
    );
  }
}
