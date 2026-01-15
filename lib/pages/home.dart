import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/chat/ui/chat_list_screen_ui.dart';
import 'package:pegion/features/chat/ui/contacts_screen.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        title: Text('Chats', style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ContactsScreen()),
              );
            },
            icon: FaIcon(FontAwesomeIcons.addressBook),
          ),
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
      body: Center(child: ChatListScreenUi()),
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
}
