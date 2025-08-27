import 'package:coding_tip/data/message.dart';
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
        isUnread: true,
        avatarUrl: "https://i.pravatar.cc/150?img=1",
      ),
      Message(
        id: "2",
        senderId: "1",

        senderName: "Priya Singh",
        lastMessage: "Let’s catch up tomorrow!",
        time: DateTime.now().subtract(const Duration(hours: 1)),
        isUnread: false,
        avatarUrl: "https://i.pravatar.cc/150?img=2",
      ),
      Message(
        id: "3",
        senderId: "2",
        senderName: "Ankit Kumar",
        lastMessage: "Meeting confirmed for 5 PM.",
        time: DateTime.now().subtract(const Duration(days: 1)),
        isUnread: true,
        avatarUrl: "https://i.pravatar.cc/150?img=3",
      ),
    ]);
  }

  void markAsRead(String id) {
    int index = messages.indexWhere((m) => m.id == id);
    if (index != -1) {
      messages[index] = Message(
        id: messages[index].id,
        senderId: messages[index].senderId,
        senderName: messages[index].senderName,
        lastMessage: messages[index].lastMessage,
        time: messages[index].time,
        isUnread: false,
        avatarUrl: messages[index].avatarUrl,
      );
      messages.refresh();
    }
  }
}
