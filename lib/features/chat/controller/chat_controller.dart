import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:pegion/shared/models/message.dart';

class ChatController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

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

  // send messages
  Future<void> sendMessage(
    String receiverID,
    String receiverEmail,
    String receiverName,
    String message,
  ) async {
    if (_auth.currentUser == null) return;

    // get current user info
    final String currentUserID = _auth.currentUser!.uid;
    final String currentUserEmail = _auth.currentUser!.email!;
    final currentUserDoc = await _firestore
        .collection('Users')
        .doc(currentUserID)
        .get();

    final currentUserName = currentUserDoc.data()?['name'] ?? 'unnamed';

    final Timestamp timestamp = Timestamp.now();

    // create message
    Message newMessage = Message(
      senderEmail: currentUserEmail,
      senderID: currentUserID,
      receiverID: receiverID,
      message: message,
      timestamp: timestamp,
    );

    // construct a chat room
    List<String> ids = [currentUserID, receiverID];
    ids.sort();
    String chatRoomID = ids.join('_');

    final chatRoomRef = _firestore.collection("chat_rooms").doc(chatRoomID);

    // add message to database
    await chatRoomRef.collection("messages").add(newMessage.toMap());

    await chatRoomRef.set({
      'users': ids,
      'usersEmails': [currentUserEmail, receiverEmail],
      'usersNames': [currentUserName, receiverName],
      'lastMessage': message,
      'lastMessageAt': timestamp,
      'lastSenderID': currentUserID,
    }, SetOptions(merge: true));
  }

  // get messages
  Stream<QuerySnapshot> getMessages(String userID, String otherUserID) {
    // construct a chat room
    List<String> ids = [userID, otherUserID];
    ids.sort();
    String chatRoomID = ids.join('_');

    return _firestore
        .collection("chat_rooms")
        .doc(chatRoomID)
        .collection("messages")
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  // get users only if they have chat history
  Stream<QuerySnapshot> getChatUserStream(String currentUserID) {
    return _firestore
        .collection('chat_rooms')
        .where('users', arrayContains: currentUserID)
        .where('lastMessageAt', isNull: false)
        .orderBy('lastMessageAt', descending: true)
        .snapshots();
  }

  // delete chat room
  Future<void> deleteChatRoom(String chatRoomID) async {
    final chatref = _firestore.collection('chat_rooms').doc(chatRoomID);

    final messages = await chatref.collection('messages').get();

    // IMP delete the messages first so that they arent orphaned after deleting chatref collection
    for (final doc in messages.docs) {
      await doc.reference.delete();
    }

    // delete the collection
    await chatref.delete();
  }
}
