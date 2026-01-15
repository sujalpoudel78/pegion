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
    final currentUserName =
        FirebaseAuth.instance.currentUser!.displayName ?? 'unknown';
    return Scaffold(body: _buildChatList(currentUserID, currentUserName));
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

            return UserTile(
              // HACK: conatcts usertile tile reuse, so thats why it says email
              email: chat['lastMessage'] ?? '',
              name: (chat['usersNames'] as List).firstWhere(
                (name) => name != currentUserName,
                orElse: () => 'Unknown',
              ),
              onTap: () {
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
