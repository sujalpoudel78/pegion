import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/chat_screen.dart';
import 'package:pegion/features/chat/ui/user_tile.dart';

class ChatListScreenUi extends StatelessWidget {
  ChatListScreenUi({super.key});

  final ChatController _chatController = ChatController();

  @override
  Widget build(BuildContext context) {
    final currentUserID = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUserID)
          .snapshots(),
      builder: (context, userSnapshot) {
        if (!userSnapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final currentUserName = userSnapshot.data!.get('name') ?? 'unknown';

        // Now call your existing _buildChatList with currentUserName
        return Scaffold(body: _buildChatList(currentUserID, currentUserName));
      },
    );
  }

  Widget _buildChatList(String currentUserID, String currentUserName) {
    return StreamBuilder(
      stream: _chatController.getChatUserStream(currentUserID),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Text('error');
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Text('no chats yet');
        }

        final chats = snapshot.data!.docs;

        return ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index].data() as Map<String, dynamic>;

            // get the other user's ID
            final otherUserID = (chat['users'] as List).firstWhere(
              (id) => id != currentUserID,
            );
            final otherUserEmail = (chat['usersEmails'] as List).firstWhere(
              (email) => email != FirebaseAuth.instance.currentUser!.email,
            );
            final otherUserName = (chat['usersNames'] as List).firstWhere(
              (name) => name != currentUserName,
              orElse: () => 'Unknown',
            );

            return UserTile(
              // HACK: conatcts usertile tile reuse, so thats why it says email
              email: chat['lastMessage'] ?? '',
              name: otherUserName,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      receiverID: otherUserID,
                      receiverEmail: otherUserEmail,
                      receiverName: otherUserName,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
