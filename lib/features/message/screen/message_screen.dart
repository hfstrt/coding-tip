import 'package:coding_tip/features/chat/screen/chat_screen.dart';
import 'package:coding_tip/features/message/controller/message_controller.dart';
import 'package:coding_tip/data/message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MessageController.instance;
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Messages"),
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.clear, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.messages.isEmpty) {
          return Center(
            child: Text(
              "No messages yet",
              style: TextStyle(color: theme.onSurfaceVariant),
            ),
          );
        }

        return ListView.separated(
          itemCount: controller.messages.length,
          separatorBuilder: (_, __) =>
              Divider(color: theme.outlineVariant.withOpacity(0.3)),
          itemBuilder: (context, index) {
            final msg = controller.messages[index];

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(msg.avatarUrl),
                radius: 25,
              ),
              title: Text(
                msg.senderName,
                style: TextStyle(
                  color: theme.onSurface,
                  fontWeight: msg.status == MessageStatus.read
                      ? FontWeight.normal
                      : FontWeight.bold,
                ),
              ),
              subtitle: Row(
                children: [
                  _buildStatusIcon(msg.status, theme),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      msg.lastMessage,
                      style: TextStyle(
                        color: theme.onSurfaceVariant,
                        fontWeight: msg.status == MessageStatus.read
                            ? FontWeight.normal
                            : FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              trailing: Text(
                _formatTime(msg.time),
                style: TextStyle(
                  color: msg.status == MessageStatus.read
                      ? theme.onSurfaceVariant
                      : theme.primary,
                  fontSize: 12,
                  fontWeight: msg.status == MessageStatus.read
                      ? FontWeight.normal
                      : FontWeight.bold,
                ),
              ),
              onTap: () {
                // Mark as read when opened
                controller.updateMessageStatus(msg.id, MessageStatus.read);

                Get.toNamed("/chat", arguments: {
                  "currentUserId": controller.currentUserId,
                  "chatWithId": msg.senderId,
                  "chatWithName": msg.senderName,
                });
              },
            );
          },
        );
      }),
    );
  }

  /// WhatsApp style ticks
  Widget _buildStatusIcon(MessageStatus status, ColorScheme theme) {
    switch (status) {
      case MessageStatus.sent:
        return const Icon(Icons.check, size: 16, color: Colors.grey);
      case MessageStatus.delivered:
        return const Icon(Icons.done_all, size: 16, color: Colors.grey);
      case MessageStatus.read:
        return const Icon(Icons.done_all, size: 16, color: Colors.blue);
      default:
        return const SizedBox.shrink();
    }
  }

  /// Format chat time display
  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays == 0) {
      return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
    } else if (difference.inDays == 1) {
      return "Yesterday";
    } else if (difference.inDays < 7) {
      final weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
      return weekdays[time.weekday - 1];
    } else {
      return "${time.day}/${time.month}/${time.year}";
    }
  }
}
