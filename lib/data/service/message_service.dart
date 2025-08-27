import 'package:get/get.dart';
import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/message.dart';

class MessageService extends GetxService {
  late FirebaseRepository<Message> _repo;
  var messages = <Message>[].obs;

  Future<MessageService> init() async {
    _repo = FirebaseRepository<Message>(
      collectionPath: 'messages',
      fromMap: (data, id) => Message.fromMap(data, id),
    );

    _repo.streamAll().listen((data) => messages.assignAll(data));
    return this;
  }

  Future<void> setMessage(Message message) => _repo.set(message.id, message.toMap());
  Future<void> deleteMessage(String id) => _repo.delete(id);
  Future<Message?> getMessage(String id) => _repo.getById(id);
}
