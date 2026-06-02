import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Generic method to add a document
  Future<void> addDocument(String collectionPath, Map<String, dynamic> data) async {
    await _db.collection(collectionPath).add(data);
  }

  // Generic method to set a document with a specific ID
  Future<void> setDocument(String collectionPath, String docId, Map<String, dynamic> data) async {
    await _db.collection(collectionPath).doc(docId).set(data, SetOptions(merge: true));
  }

  // Generic method to get a document stream
  Stream<DocumentSnapshot> documentStream(String collectionPath, String docId) {
    return _db.collection(collectionPath).doc(docId).snapshots();
  }

  // Generic method to get a collection stream
  Stream<QuerySnapshot> collectionStream(String collectionPath) {
    return _db.collection(collectionPath).snapshots();
  }

  // Generic method to update a document
  Future<void> updateDocument(String collectionPath, String docId, Map<String, dynamic> data) async {
    await _db.collection(collectionPath).doc(docId).update(data);
  }

  // Generic method to delete a document
  Future<void> deleteDocument(String collectionPath, String docId) async {
    await _db.collection(collectionPath).doc(docId).delete();
  }
}
