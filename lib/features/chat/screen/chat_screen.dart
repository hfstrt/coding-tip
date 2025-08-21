import 'package:coding_tip/app_importer.dart';
import 'package:coding_tip/features/chat/controller/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Receive arguments from Get.toNamed
    final args = Get.arguments as Map<String, dynamic>;
    final String chatWithName = args["chatWithName"];
    final String chatWithId = args["chatWithId"];
    final String currentUserId = args["currentUserId"];

    final theme = Theme.of(context).colorScheme;
    final ChatController controller = Get.put(
      ChatController(currentUserId: currentUserId, chatWithId: chatWithId),
    );

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Text(
                chatWithName[0],
                style: xLargeBoldText.copyWith(color: darkRed),
              ),
            ),
            gapSmW,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(chatWithName, style: largeBoldText),
                Text("online", style: smallText),
              ],
            ),
          ],
        ),
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              switch (value) {
                case 'clear':
                  controller.clearChat();
                  break;
                case 'block':
                  controller.blockUser(chatWithId);
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'clear',
                child: Text('Clear Chat'),
              ),
              const PopupMenuItem(
                value: 'block',
                child: Text('Block User'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.messages.isEmpty) {
                return Center(
                  child: Text(
                    "No messages yet",
                    style: TextStyle(color: theme.onSurfaceVariant),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(8),
                reverse: true,
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final msg =
                  controller.messages[controller.messages.length -
                      1 -
                      index];
                  final bool isMe = msg.senderId == currentUserId;

                  return Align(
                    alignment:
                    isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? theme.primary : theme.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg.message,
                            style: TextStyle(
                              color: isMe ? theme.onPrimary : theme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${msg.time.hour.toString().padLeft(2, '0')}:${msg.time.minute.toString().padLeft(2, '0')}",
                            style: TextStyle(
                              color: isMe
                                  ? theme.onPrimary.withOpacity(0.7)
                                  : theme.onSurfaceVariant,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          const Divider(height: 1),
          _buildInputBar(theme, controller),
        ],
      ),
    );
  }

  Widget _buildInputBar(ColorScheme theme, ChatController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: messageController,
              decoration: InputDecoration(
                hintText: "Type a message...",
                filled: true,
                fillColor: theme.surfaceVariant,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              controller.sendMessage(messageController.text);
              messageController.clear();
            },
            child: CircleAvatar(
              backgroundColor: theme.primary,
              child: Icon(Icons.send, color: theme.onPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
