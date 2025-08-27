import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseRepository<T> {
  final String collectionPath;
  final T Function(Map<String, dynamic> data, String documentId) fromMap;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  FirebaseRepository({
    required this.collectionPath,
    required this.fromMap,
  });

  CollectionReference get _collection => _firestore.collection(collectionPath);

  // ================== BASIC CRUD OPERATIONS ==================

  /// Create or Update document
  Future<void> set(String id, Map<String, dynamic> data) async {
    try {
      await _collection.doc(id).set(data, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to set document: $e');
    }
  }

  /// Add new document with auto-generated ID
  Future<String> add(Map<String, dynamic> data) async {
    try {
      final doc = await _collection.add(data);
      return doc.id;
    } catch (e) {
      throw Exception('Failed to add document: $e');
    }
  }

  /// Update document
  Future<void> update(String id, Map<String, dynamic> data) async {
    try {
      await _collection.doc(id).update(data);
    } catch (e) {
      throw Exception('Failed to update document: $e');
    }
  }

  /// Delete document
  Future<void> delete(String id) async {
    try {
      await _collection.doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete document: $e');
    }
  }

  // ================== READ OPERATIONS ==================

  /// Get single document by ID
  Future<T?> getById(String id) async {
    try {
      final doc = await _collection.doc(id).get();
      if (doc.exists && doc.data() != null) {
        return fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get document by ID: $e');
    }
  }

  /// Get all documents in collection
  Future<List<T>> getAll() async {
    try {
      final snapshot = await _collection.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get all documents: $e');
    }
  }

  // ================== STREAM OPERATIONS ==================

  /// Stream all documents in collection
  Stream<List<T>> streamAll() {
    return _collection.snapshots().map(
          (snapshot) => snapshot.docs
          .map((doc) =>
          fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList(),
    );
  }

  /// Stream a single document by ID
  Stream<T?> streamById(String id) {
    return _collection.doc(id).snapshots().map((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        return fromMap(snapshot.data() as Map<String, dynamic>, snapshot.id);
      }
      return null;
    });
  }

  // ================== QUERY OPERATIONS ==================

  /// Query documents with where clause
  Future<List<T>> queryWhere({
    required String field,
    required dynamic isEqualTo,
    int? limit,
  }) async {
    try {
      Query query = _collection.where(field, isEqualTo: isEqualTo);
      if (limit != null) {
        query = query.limit(limit);
      }
      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to query documents: $e');
    }
  }

  /// Stream documents with where clause
  Stream<List<T>> streamWhere({
    required String field,
    required dynamic isEqualTo,
    int? limit,
  }) {
    Query query = _collection.where(field, isEqualTo: isEqualTo);
    if (limit != null) {
      query = query.limit(limit);
    }
    return query.snapshots().map((snapshot) => snapshot.docs
        .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList());
  }

  /// Query documents with multiple where clauses
  Future<List<T>> queryMultipleWhere(List<QueryCondition> conditions,
      {int? limit, String? orderBy, bool descending = false}) async {
    try {
      Query query = _collection;

      // Apply all where conditions
      for (final condition in conditions) {
        query = query.where(condition.field, isEqualTo: condition.isEqualTo);
      }

      // Apply ordering if specified
      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }

      // Apply limit if specified
      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to query with multiple conditions: $e');
    }
  }

  /// Query with array contains
  Future<List<T>> queryArrayContains({
    required String field,
    required dynamic value,
    int? limit,
  }) async {
    try {
      Query query = _collection.where(field, arrayContains: value);
      if (limit != null) {
        query = query.limit(limit);
      }
      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to query array contains: $e');
    }
  }

  // ================== UTILITY OPERATIONS ==================

  /// Check if document exists
  Future<bool> exists(String id) async {
    try {
      final doc = await _collection.doc(id).get();
      return doc.exists;
    } catch (e) {
      throw Exception('Failed to check document existence: $e');
    }
  }

  /// Count documents in collection
  Future<int> count() async {
    try {
      final snapshot = await _collection.count().get();
      return snapshot.count ?? 0;
    } catch (e) {
      throw Exception('Failed to count documents: $e');
    }
  }

  /// Get documents with pagination
  Future<List<T>> getPaginated({
    int limit = 10,
    DocumentSnapshot? startAfter,
    String? orderBy,
    bool descending = false,
  }) async {
    try {
      Query query = _collection;

      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }

      if (startAfter != null) {
        query = query.startAfterDocument(startAfter);
      }

      query = query.limit(limit);

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get paginated documents: $e');
    }
  }

  // ================== BATCH OPERATIONS ==================

  /// Batch write operations
  Future<void> batchWrite(List<BatchOperation<T>> operations) async {
    try {
      final batch = _firestore.batch();

      for (final operation in operations) {
        final docRef = _collection.doc(operation.id);
        switch (operation.type) {
          case BatchOperationType.set:
            batch.set(docRef, operation.data!);
            break;
          case BatchOperationType.update:
            batch.update(docRef, operation.data!);
            break;
          case BatchOperationType.delete:
            batch.delete(docRef);
            break;
        }
      }

      await batch.commit();
    } catch (e) {
      throw Exception('Failed to perform batch write: $e');
    }
  }

  // ================== ADVANCED QUERY OPERATIONS ==================

  /// Query with range (greater than, less than)
  Future<List<T>> queryRange({
    required String field,
    dynamic greaterThan,
    dynamic greaterThanOrEqualTo,
    dynamic lessThan,
    dynamic lessThanOrEqualTo,
    int? limit,
    String? orderBy,
    bool descending = false,
  }) async {
    try {
      Query query = _collection;

      if (greaterThan != null) {
        query = query.where(field, isGreaterThan: greaterThan);
      }
      if (greaterThanOrEqualTo != null) {
        query = query.where(field, isGreaterThanOrEqualTo: greaterThanOrEqualTo);
      }
      if (lessThan != null) {
        query = query.where(field, isLessThan: lessThan);
      }
      if (lessThanOrEqualTo != null) {
        query = query.where(field, isLessThanOrEqualTo: lessThanOrEqualTo);
      }

      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to query range: $e');
    }
  }

  /// Search documents (requires setting up indexes)
  Future<List<T>> search({
    required String field,
    required String searchTerm,
    int? limit,
  }) async {
    try {
      Query query = _collection
          .where(field, isGreaterThanOrEqualTo: searchTerm)
          .where(field, isLessThanOrEqualTo: '$searchTerm\uf8ff');

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to search documents: $e');
    }
  }
}

// ================== HELPER CLASSES ==================

/// Helper class for query conditions
class QueryCondition {
  final String field;
  final dynamic isEqualTo;

  QueryCondition({required this.field, required this.isEqualTo});
}

/// Helper class for batch operations
class BatchOperation<T> {
  final String id;
  final BatchOperationType type;
  final Map<String, dynamic>? data;

  BatchOperation({
    required this.id,
    required this.type,
    this.data,
  });

  /// Factory constructors for different operation types
  factory BatchOperation.set(String id, Map<String, dynamic> data) {
    return BatchOperation(
      id: id,
      type: BatchOperationType.set,
      data: data,
    );
  }

  factory BatchOperation.update(String id, Map<String, dynamic> data) {
    return BatchOperation(
      id: id,
      type: BatchOperationType.update,
      data: data,
    );
  }

  factory BatchOperation.delete(String id) {
    return BatchOperation(
      id: id,
      type: BatchOperationType.delete,
    );
  }
}

/// Enum for batch operation types
enum BatchOperationType { set, update, delete }
