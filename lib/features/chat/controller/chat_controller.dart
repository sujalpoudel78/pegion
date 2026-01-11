import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

class ChatController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get the current stream of users
  Stream<List<Map<String, dynamic>>> getUsersStream() {
    return _firestore.collection("Users").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  // create user in firestore if not exists
  Future<void> createUserIfNotExists(User firebaseUser, {String? name}) async {
    final docRef = _firestore.collection('Users').doc(firebaseUser.uid);

    final doc = await docRef.get();

    if (!doc.exists) {
      await docRef.set({
        'uid': firebaseUser.uid,
        'name': name ?? firebaseUser.displayName ?? 'unnamed',
        'email': firebaseUser.email ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
      debugPrint('user created ${firebaseUser.email}');
    } else {
      debugPrint('user already exists');
    }
  }
}
