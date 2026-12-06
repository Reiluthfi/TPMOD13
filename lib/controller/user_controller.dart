import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot<Map<String, dynamic>>> streamUsers() {
    return _users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}