import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/chat_screen.dart';
import 'package:pegion/features/chat/ui/user_tile.dart';

class ChatListScreenUi extends StatelessWidget {
  ChatListScreenUi({super.key});

  final ChatController _chatController = ChatController();

  void _showDeleteDialog(BuildContext context, String chatRoomID) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Wrap(
            // mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: InkWell(
                  splashColor: Theme.of(context).colorScheme.surfaceDim,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('Are you sure?'),
                        content: SingleChildScrollView(
                          child: ListBody(
                            children: [
                              Text(
                                'This will delete all you chats with this user',
                              ),
                              Text(
                                'This action cannot be undone',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  // color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('No'),
                          ),
                          TextButton(
                            onPressed: () {
                              _chatController.deleteChatRoom(chatRoomID);
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Yes',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                    child: Row(
                      children: [
                        FaIcon(
                          color: Theme.of(context).colorScheme.error,
                          FontAwesomeIcons.trash,
                        ),
                        SizedBox(width: 20),
                        Text(
                          'Delete',
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                fontVariations: [FontVariation('wght', 600)],
                                color: Theme.of(context).colorScheme.error,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final currentUserID = user.uid;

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
          return Center(child: Text('error'));
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(fontSize: 15),
                children: [
                  TextSpan(text: 'No chats yet \n Click on the\n'),
                  WidgetSpan(
                    // alignment: PlaceholderAlignment.middle,
                    child: FaIcon(
                      FontAwesomeIcons.solidPenToSquare,
                      color: Theme.of(context).colorScheme.onSurface,
                      size: 18,
                    ),
                  ),
                  TextSpan(text: '\nicon to start a chat'),
                ],
              ),
            ),
          );
        }

        final chats = snapshot.data!.docs;

        return ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index].data() as Map<String, dynamic>;

            // get the other user's details
            final receiverID = (chat['users'] as List).firstWhere(
              (id) => id != currentUserID,
            );
            final receiverEmail = (chat['usersEmails'] as List).firstWhere(
              (email) => email != FirebaseAuth.instance.currentUser!.email,
            );
            final receiverName = (chat['usersNames'] as List).firstWhere(
              (name) => name != currentUserName,
              orElse: () => 'Unknown',
            );

            // get chatroom id
            List<String> ids = [currentUserID, receiverID];
            ids.sort();
            String chatRoomID = ids.join('_');

            return UserTile(
              // HACK: conatcts usertile tile reuse, so thats why it says email
              email: chat['lastMessage'] ?? '',
              name: receiverName,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      receiverID: receiverID,
                      receiverEmail: receiverEmail,
                      receiverName: receiverName,
                    ),
                  ),
                );
              },
              onLongPress: () {
                _showDeleteDialog(context, chatRoomID);
              },
            );
          },
        );
      },
    );
  }
}
