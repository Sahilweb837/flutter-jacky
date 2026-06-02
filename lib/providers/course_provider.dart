import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/firestore_service.dart';

// Provider for the FirestoreService instance
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

// StreamProvider to get a list of all courses
final coursesStreamProvider = StreamProvider<QuerySnapshot>((ref) {
  return ref.watch(firestoreServiceProvider).collectionStream('courses');
});
