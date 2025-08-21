// notification_screen.dart
import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/notification/controller/notification_controller.dart';
import 'package:coding_tip/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  // Track which notifications are expanded
  final expandedMap = <int, bool>{}.obs;

  @override
  Widget build(BuildContext context) {
    final NotificationController controller = NotificationController.instance;
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications", style: TextStyle(color: theme.onPrimary)),
      ),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return Center(
            child: Text(
              "No notifications",
              style: TextStyle(color: theme.onSurface),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final item = controller.notifications[index];
            final isRead = item["isRead"] as bool;
            final isExpanded = expandedMap[index] ?? false;

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              elevation: 1.0,
              shadowColor: ThemeController.instance.isDarkMode
                  ? Colors.white
                  : Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () {
                  // Toggle expanded state
                  expandedMap[index] = !isExpanded;
                  // Mark as read
                  controller.markAsRead(index);
                },
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: theme.primary,
                            child: Icon(Icons.notifications, color: theme.onPrimary),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["title"],
                                  style: TextStyle(
                                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                                    color: theme.onSurface,
                                  ),
                                ),
                                Text(
                                  item["time"],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: theme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                      const SizedBox(height: 6),
                      // Body text
                      Text(
                        item["body"],
                        style: TextStyle(color: theme.onSurfaceVariant),
                        maxLines: isExpanded ? null : 2,
                        overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
