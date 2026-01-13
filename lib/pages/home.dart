import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/chat_screen.dart';
import 'package:pegion/features/chat/ui/user_tile.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final ChatController _chatController = ChatController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        title: Text('Chats', style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          IconButton(
            onPressed: () async {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(signoutSnackBar(context));
              await FirebaseAuth.instance.signOut();
            },
            icon: FaIcon(FontAwesomeIcons.arrowRightFromBracket),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Theme.of(context).colorScheme.surfaceDim,
            height: 1,
          ),
        ),
      ),
      body: Center(child: _buildUserList()),
    );
  }

  SnackBar signoutSnackBar(BuildContext context) {
    return SnackBar(
      backgroundColor: Theme.of(context).colorScheme.surfaceDim,
      content: Flex(
        direction: Axis.horizontal,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FaIcon(FontAwesomeIcons.circleXmark),
          ),
          Text(
            'Signed out',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontSize: 15),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(8),
      duration: Duration(seconds: 3),
      shape: StadiumBorder(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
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
    );
  }
}
