//
// import 'package:coding_tip/app_importer.dart';
// import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
//
//
// class _AppearanceCard extends StatelessWidget  {
//   final double width;
//   const _AppearanceCard({required this.width});
//   @override
//   Widget build(BuildContext context) {
//
//     final c = Get.find<SettingsController>();
//     return _CardShell(
//       title: 'Appearance',
//       width: width,
//       children: [
//         Obx(() => ListTile(
//           title: const Text('Theme'),
//           subtitle: Text(_themeLabel(c.themeMode.value)),
//           trailing: DropdownButton<ThemeMode>(
//             value: c.themeMode.value,
//             onChanged: (mode) => c.setThemeMode(mode ?? ThemeMode.system),
//             items: const [
//               DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
//               DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
//               DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
//             ],
//           ),
//         )),
//         Obx(() => ListTile(
//           title: const Text('Font size'),
//           subtitle: Text('Current: ${c.fontScale.value.toStringAsFixed(1)}x'),
//           trailing: SizedBox(
//             width: 200,
//             child: Slider(
//               value: c.fontScale.value,
//               min: 0.8,
//               max: 1.4,
//               divisions: 6,
//               label: '${c.fontScale.value.toStringAsFixed(1)}x',
//               onChanged: (v) => c.fontScale.value = v,
//             ),
//           ),
//         )),
//         ListTile(
//           title: const Text('Accent color'),
//           subtitle: const Text('Coming soon'),
//           trailing: const Icon(Icons.palette_outlined),
//           onTap: () => Get.snackbar('Coming soon', 'Custom accent color'),
//         ),
//       ],
//     );
//   }
//
//   static String _themeLabel(ThemeMode m) =>
//       m == ThemeMode.dark ? 'Dark' : m == ThemeMode.light ? 'Light' : 'System';
// }


import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/post_view/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AppearanceCard extends StatelessWidget {
  final double width;
  const AppearanceCard({required this.width});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<SettingsController>();

    return CardShell(
      title: 'Appearance',
      width: width,
      children: [
        Obx(() => ListTile(
          title: const Text('Theme'),
          subtitle: Text(_themeLabel(c.themeMode.value)),
          trailing: DropdownButton<ThemeMode>(
            value: c.themeMode.value,
            onChanged: (mode) => c.setThemeMode(mode ?? ThemeMode.system),
            items: const [
              DropdownMenuItem(
                  value: ThemeMode.system, child: Text('System')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
            ],
          ),
        )),
        Obx(() => ListTile(
          title: const Text('Font size'),
          subtitle:
          Text('Current: ${c.fontScale.value.toStringAsFixed(1)}x'),
          trailing: SizedBox(
            width: 200,
            child: Slider(
              value: c.fontScale.value,
              min: 0.8,
              max: 1.4,
              divisions: 6,
              label: '${c.fontScale.value.toStringAsFixed(1)}x',
              onChanged: (v) => c.fontScale.value = v,
            ),
          ),
        )),
        ListTile(
          title: const Text('Accent color'),
          subtitle: const Text('Coming soon'),
          trailing: const Icon(Icons.palette_outlined),
          onTap: () => Get.snackbar('Coming soon', 'Custom accent color'),
        ),
      ],
    );
  }

  static String _themeLabel(ThemeMode m) =>
      m == ThemeMode.dark ? 'Dark' : m == ThemeMode.light ? 'Light' : 'System';
}


class CardShell extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final double width;

  const CardShell({
    required this.title,
    required this.children,
    required this.width,
    super.key,
  });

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
