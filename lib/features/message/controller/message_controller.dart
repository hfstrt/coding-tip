import 'package:coding_tip/data/models/message.dart';
import 'package:get/get.dart';

class MessageController extends GetxController {
  static MessageController get instance => Get.find<MessageController>();
  final RxList<Message> messages = <Message>[].obs;

  String currentUserId = "sa";

  @override
  void onInit() {
    super.onInit();
    loadMessages();
  }

  void loadMessages() {
    messages.addAll([
      Message(
        id: "1",
        senderId: "21",
        senderName: "Rahul Sharma",
        lastMessage: "Hey! How’s your project going?",
        time: DateTime.now().subtract(const Duration(minutes: 2)),
        avatarUrl: "https://i.pravatar.cc/150?img=1",
        status: MessageStatus.sent,
      ),
      Message(
        id: "2",
        senderId: "1",
        senderName: "Priya Singh",
        lastMessage: "Let’s catch up tomorrow!",
        time: DateTime.now().subtract(const Duration(hours: 1)),
        avatarUrl: "https://i.pravatar.cc/150?img=2",
        status: MessageStatus.delivered,
      ),
      Message(
        id: "3",
        senderId: "2",
        senderName: "Ankit Kumar",
        lastMessage: "Meeting confirmed for 5 PM.",
        time: DateTime.now().subtract(const Duration(days: 1)),
        avatarUrl: "https://i.pravatar.cc/150?img=3",
        status: MessageStatus.read,
      ),
    ]);
  }

  /// Update status of a message (like marking delivered or read)
  void updateMessageStatus(String id, MessageStatus newStatus) {
    int index = messages.indexWhere((m) => m.id == id);
    if (index != -1) {
      messages[index] = Message(
        id: messages[index].id,
        senderId: messages[index].senderId,
        senderName: messages[index].senderName,
        lastMessage: messages[index].lastMessage,
        time: messages[index].time,
        avatarUrl: messages[index].avatarUrl,
        status: newStatus,
      );
      messages.refresh();
    }
  }
}
