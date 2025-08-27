import 'package:get/get.dart';
import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/notification.dart';

class NotificationService extends GetxService {
  late FirebaseRepository<NotificationModel> _repo;
  var notifications = <NotificationModel>[].obs;

  Future<NotificationService> init() async {
    _repo = FirebaseRepository<NotificationModel>(
      collectionPath: 'notifications',
      fromMap: (data, id) => NotificationModel.fromJson(data, id),
    );

    _repo.streamAll().listen((data) => notifications.assignAll(data));
    return this;
  }

  Future<void> setNotification(NotificationModel notification) =>
      _repo.set(notification.id, notification.toJson());

  Future<void> deleteNotification(String id) => _repo.delete(id);
  Future<NotificationModel?> getNotification(String id) => _repo.getById(id);
}
