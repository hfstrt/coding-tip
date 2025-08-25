import 'package:coding_tip/data/models/chat.dart';
import 'package:get/get.dart';


class ChatController extends GetxController {
  final String currentUserId;
  final String chatWithId;

  ChatController({required this.currentUserId, required this.chatWithId});

  final RxList<ChatMessage> messages = <ChatMessage>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadChat();
  }

  void loadChat() {
    messages.addAll([
      ChatMessage(
        senderId: chatWithId,
        message: "Hey! How's it going?",
        time: DateTime.now().subtract(const Duration(minutes: 10)),
      ),
      ChatMessage(
        senderId: currentUserId,
        message: "All good! Working on the project.",
        time: DateTime.now().subtract(const Duration(minutes: 8)),
      ),
      ChatMessage(
        senderId: chatWithId,
        message: "Nice! Let's sync up later.",
        time: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    ]);
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    messages.add(ChatMessage(
      senderId: currentUserId,
      message: text,
      time: DateTime.now(),
    ));
    messages.refresh();
  }

  void clearChat() {}

  void blockUser(String chatWithId) {}
}
