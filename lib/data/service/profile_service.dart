import 'package:coding_tip/data/firebase/firebase_repository.dart';
import 'package:coding_tip/data/models/profile.dart';
import 'package:get/get.dart';


class ProfileService extends GetxService {
  late FirebaseRepository<ProfileModel> _repo;
  var profiles = <ProfileModel>[].obs;

  Future<ProfileService> init() async {
    _repo = FirebaseRepository<ProfileModel>(
      collectionPath: 'profiles',
      fromMap: (data, id) => ProfileModel.fromMap(data, id),
    );

    _repo.streamAll().listen((data) => profiles.assignAll(data));
    return this;
  }

  Future<void> setProfile(ProfileModel profile) => _repo.set(profile.id, profile.toMap());
  Future<void> deleteProfile(String id) => _repo.delete(id);
  Future<ProfileModel?> getProfile(String id) => _repo.getById(id);
}
