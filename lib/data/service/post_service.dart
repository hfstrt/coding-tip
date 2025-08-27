import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/post.dart';
import 'package:get/get.dart';


class PostService extends GetxService {
  late FirebaseRepository<PostModel> _repo;
  var posts = <PostModel>[].obs;

  Future<PostService> init() async {
    _repo = FirebaseRepository<PostModel>(
      collectionPath: 'posts',
      fromMap: (data, id) => PostModel.fromMap(data, id),
    );

    _repo.streamAll().listen((data) => posts.assignAll(data));
    return this;
  }

  Future<void> setPost(PostModel post) => _repo.set(post.id, post.toMap());
  Future<void> deletePost(String id) => _repo.delete(id);
  Future<PostModel?> getPost(String id) => _repo.getById(id);
}
