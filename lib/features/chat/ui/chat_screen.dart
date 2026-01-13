import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';

class ChatScreen extends StatefulWidget {
  final String receiverEmail;
  final String receiverID;

  ChatScreen({
    super.key,
    required this.receiverEmail,
    required this.receiverID,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // message controller
  final TextEditingController _messageController = TextEditingController();

  // chat and auth service
  final ChatController _chatController = ChatController();
  final AuthController _authController = AuthController();

  // send message function
  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chatController.sendMessage(
        widget.receiverID,
        _messageController.text,
      );
    }
    // clear message box
    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        title: Text(
          widget.receiverEmail,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Theme.of(context).colorScheme.surfaceDim,
            height: 1,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(child: _buildMessageList()),
              _buildUserInput(),
            ],
          ),
        ),
      ),
    );
  }

  //build message list
  Widget _buildMessageList() {
    String senderID = _authController.currentUserID;
    print('senderID: $senderID');

    return StreamBuilder(
      stream: _chatController.getMessages(widget.receiverID, senderID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Error');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }

        return ListView(
          children: snapshot.data!.docs
              .map((doc) => _buildMessageItem(doc))
              .toList(),
        );
      },
    );
  }

  // build each message item
  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Text(data['message']);
  }

  Widget _buildUserInput() {
    return Row(
      children: [
        Expanded(
          // TODO : create a proper text field
          child: AuthField(controller: _messageController, hintText: 'Message'),
        ),
        IconButton(
          onPressed: sendMessage,
          icon: FaIcon(FontAwesomeIcons.solidPaperPlane),
        ),
      ],
    );
  }
}
