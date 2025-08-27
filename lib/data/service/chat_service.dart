import 'package:coding_tip/data/models/chat.dart';
import 'package:get/get.dart';
import 'package:coding_tip/data/firebase/firebase_repository.dart';

class ChatService extends GetxService {
  late FirebaseRepository<ChatMessage> _repo;
  var messages = <ChatMessage>[].obs;

  Future<ChatService> init() async {
    _repo = FirebaseRepository<ChatMessage>(
      collectionPath: 'chat_messages',
      fromMap: (data, id) => ChatMessage.fromMap(data),
    );

    // Listen to real-time updates
    _repo.streamAll().listen((data) => messages.assignAll(data));
    return this;
  }

  // Send or update message
  Future<void> setMessage(ChatMessage message, {String? id}) {
    if (id != null) {
      return _repo.set(id, message.toMap());
    } else {
      return _repo.add(message.toMap());
    }
  }

  // Delete message
  Future<void> deleteMessage(String id) => _repo.delete(id);

  // Get single message by ID
  Future<ChatMessage?> getMessage(String id) => _repo.getById(id);
}
