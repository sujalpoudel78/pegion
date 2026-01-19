import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/chat_screen.dart';
import 'package:pegion/features/chat/ui/user_tile.dart';

class ContactsScreen extends StatelessWidget {
  ContactsScreen({super.key});

  final ChatController _chatController = ChatController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        title: Text('Contacts', style: Theme.of(context).textTheme.headlineSmall),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Theme.of(context).colorScheme.surfaceDim,
            height: 1,
          ),
        ),
      ),
      body: StreamBuilder(
        stream: _chatController.getUsersStream(),
        builder: (context, snapshot) {
          final allUsers = snapshot.data ?? [];
          final users = allUsers
              .where(
                (user) =>
                    user['email'] != FirebaseAuth.instance.currentUser?.email,
              )
              .toList();
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading users'));
          }

          if (!snapshot.hasData || users.isEmpty) {
            return Center(child: Text('No users found'));
          }

          return ListView.builder(
            itemBuilder: (context, index) {
              final user = users[index];
              return UserTile(
                name: user['name'],
                email: user['email'],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(
                        receiverName: user['name'],
                        receiverEmail: user['email'],
                        receiverID: user['uid'],
                      ),
                    ),
                  );
                },
              );
            },
            itemCount: users.length,
          );
        },
      ),
    );
  }
}
