import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pegion/core/constants/env.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ChatController _chatController = ChatController();
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String get currentUserID => _auth.currentUser!.uid;
  String get currentUserEmail => _auth.currentUser!.email!;

  Future<void> initializeGoogle() async {
    await _googleSignIn.initialize(serverClientId: googleServerClientId);
  }

  Stream<User?> get authState => _auth.authStateChanges();

  // sign in with email and password
  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;

      if (user != null) {
        await _chatController.createUserIfNotExists(user);
      }
      return userCredential;
    } on FirebaseException catch (e) {
      throw Exception(e.code);
    }
  }

  // sign up with email and password
  Future<String?> register({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;
      if (user != null) {
        await _chatController.createUserIfNotExists(user, name: name);
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "An unknown error occured";
    }
  }

  // google login
  Future<UserCredential> signInWithGoogle() async {
    try {
      await initializeGoogle();

      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;
      final authorizationClient = googleUser.authorizationClient;

      GoogleSignInClientAuthorization? authorization = await authorizationClient
          .authorizationForScopes(['email', 'profile']);

      final accesstoken = authorization?.accessToken;

      if (accesstoken == null) {
        final authorization2 = await authorizationClient.authorizationForScopes(
          ['email', 'profile'],
        );

        if (authorization2?.accessToken == null) {
          throw FirebaseAuthException(code: 'error', message: 'error');
        }

        authorization = authorization2;
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: accesstoken!,
        idToken: idToken!,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final User? user = userCredential.user;

      if (user != null) {
        await _chatController.createUserIfNotExists(user);
      }

      return userCredential;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  Future<void> changeName(String newName) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await _firestore.collection('Users').doc(uid).update({'name': newName});
  }

  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> deleteAccount() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(user.uid)
          .delete();
      await user.delete();
    } on FirebaseAuthException catch (e) {
      debugPrint(e.toString());
    }
  }
}
