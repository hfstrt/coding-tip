
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class LanguageRegionCard extends StatelessWidget {
  final double width;
  const LanguageRegionCard({required this.width});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();
    return CardShell(
      title: 'Language & Region',
      width: width,
      children: [
        Obx(() => ListTile(
          title: const Text('App language'),
          trailing: DropdownButton<String>(
            value: c.language.value,
            onChanged: (v) => c.language.value = v ?? 'English',
            items: const [
              DropdownMenuItem(value: 'English', child: Text('English')),
              DropdownMenuItem(value: 'हिन्दी', child: Text('हिन्दी')),
              DropdownMenuItem(value: 'বাংলা', child: Text('বাংলা')),
              DropdownMenuItem(value: 'தமிழ்', child: Text('தமிழ்')),
            ],
          ),
        )),
        Obx(() => ListTile(
          title: const Text('Region'),
          trailing: DropdownButton<String>(
            value: c.region.value,
            onChanged: (v) => c.region.value = v ?? 'India',
            items: const [
              DropdownMenuItem(value: 'India', child: Text('India')),
              DropdownMenuItem(value: 'United States', child: Text('United States')),
              DropdownMenuItem(value: 'United Kingdom', child: Text('United Kingdom')),
            ],
          ),
        )),
      ],
    );
  }
}
