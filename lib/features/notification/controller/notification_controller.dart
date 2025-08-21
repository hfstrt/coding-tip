import 'package:get/get.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find<NotificationController>();

  // Dummy notifications (replace with API/Firestore later)
  var notifications = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    // Dummy data - later replace with Firebase/Firestore
    notifications.assignAll([
      {
        "title": "New Flowers",
        "body": "You have new flowers for sale."*40,
        "time": "1h ago",
        "isRead": false,
      },
      {
        "title": "Message",
        "body": "Jane Smith sent you a message.",
        "time": "5h ago",
        "isRead": true,
      },
    ]);
  }

  void markAsRead(int index) {
    notifications[index]["isRead"] = true;
    notifications.refresh();
  }
}
