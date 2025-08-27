import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/comment.dart';
import 'package:get/get.dart';

class CommentService extends GetxService {
  late FirebaseRepository<CommentModel> _repo;
  var comments = <CommentModel>[].obs;

  Future<CommentService> init() async {
    _repo = FirebaseRepository<CommentModel>(
      collectionPath: 'comments',
      fromMap: (data, id) => CommentModel.fromMap(data, id),
    );

    _repo.streamAll().listen((data) => comments.assignAll(data));
    return this;
  }

  Future<void> setComment(CommentModel comment) => _repo.set(comment.id, comment.toMap());
  Future<void> deleteComment(String id) => _repo.delete(id);
  Future<CommentModel?> getComment(String id) => _repo.getById(id);
}
