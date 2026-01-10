import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/user_tile.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final ChatController _chatController = ChatController();

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final email = currentUser?.email;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        title: Text('Chats', style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          IconButton(onPressed: () {}, icon: FaIcon(FontAwesomeIcons.user)),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Theme.of(context).colorScheme.surfaceDim,
            height: 1,
          ),
        ),
      ),
      body: Center(child: Column(
        children: [
          UserTile(),
          UserTile(),
        ],
      )),
    );
  }

  // Text("signed in as ${email ?? 'unknown'}"),
  // SizedBox(height: 20),
  // signoutButton(context),

  ElevatedButton signoutButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        ScaffoldMessenger.of(context).showSnackBar(signoutSnackBar(context));
        await FirebaseAuth.instance.signOut();
      },
      child: Text("Sign Out"),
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
        return CircularProgressIndicator();
      },
    );
  }
}
