import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseRepository<T> {
  final String collectionPath;
  final T Function(Map<String, dynamic> data, String documentId) fromMap;

  FirebaseRepository({
    required this.collectionPath,
    required this.fromMap,
  });

  CollectionReference get _collection =>
      FirebaseFirestore.instance.collection(collectionPath);

  /// Create or Update document
  Future<void> set(String id, Map<String, dynamic> data) async {
    await _collection.doc(id).set(data, SetOptions(merge: true));
  }

  /// Add new document (auto-generated ID)
  Future<String> add(Map<String, dynamic> data) async {
    final doc = await _collection.add(data);
    return doc.id;
  }

  /// Update document
  Future<void> update(String id, Map<String, dynamic> data) async {
    await _collection.doc(id).update(data);
  }

  /// Delete document
  Future<void> delete(String id) async {
    await _collection.doc(id).delete();
  }

  /// Get single document by ID
  Future<T?> getById(String id) async {
    final doc = await _collection.doc(id).get();
    if (doc.exists) {
      return fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  /// Get all documents in collection
  Future<List<T>> getAll() async {
    final snapshot = await _collection.get();
    return snapshot.docs
        .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  /// Listen to collection changes in real time
  Stream<List<T>> streamAll() {
    return _collection.snapshots().map(
          (snapshot) => snapshot.docs
          .map((doc) =>
          fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList(),
    );
  }
}
