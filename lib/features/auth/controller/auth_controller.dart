import 'package:firebase_auth/firebase_auth.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ChatController _chatController = ChatController();
  String get currentUserID => _auth.currentUser!.uid;


  // get auth state changes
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

  // sign up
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

  // sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
