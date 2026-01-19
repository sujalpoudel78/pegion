import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/chat/ui/chat_list_screen_ui.dart';
import 'package:pegion/features/chat/ui/contacts_screen.dart';
import 'package:pegion/features/chat/ui/profile_page.dart';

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
                MaterialPageRoute(builder: (_) => ProfilePage()),
              );
            },
            icon: FaIcon(FontAwesomeIcons.solidUser),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ContactsScreen()),
        ),
        child: FaIcon(FontAwesomeIcons.solidPenToSquare),
      ),
    );
  }

  
}
