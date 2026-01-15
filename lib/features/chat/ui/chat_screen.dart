import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/chat/controller/chat_controller.dart';
import 'package:pegion/features/chat/ui/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  final String receiverEmail;
  final String receiverID;
  final String receiverName;

  const ChatScreen({
    super.key,
    required this.receiverEmail,
    required this.receiverID,
    required this.receiverName,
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

  final ScrollController _scrollController = ScrollController();

  // send message function
  void sendMessage() async {
    final text = _messageController.text;
    _messageController.clear();
    // scroll to bottom
    _scrollController.animateTo(
      0.0, // because reversed: bottom = 0
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );

    if (text.isNotEmpty) {
      await _chatController.sendMessage(
        widget.receiverID,
        widget.receiverEmail,
        widget.receiverName,
        text,
      );
    }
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
              SizedBox(height: 10),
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

    final currentUserID = _authController.currentUserID;
    return StreamBuilder(
      stream: _chatController.getMessages(currentUserID, widget.receiverID),

      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Error');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView(
          reverse: true,
          controller: _scrollController,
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

    // check if current user
    bool isCurrenUser = data['senderID'] == _authController.currentUserID;

    // align right for sent messages
    var alignment = isCurrenUser ? Alignment.centerRight : Alignment.centerLeft;
    return Container(
      alignment: alignment,
      child: Column(
        children: [
          ChatBubble(message: data['message'], isCurrenUser: isCurrenUser),
        ],
      ),
    );
  }

  Widget _buildUserInput() {
    return Row(
      children: [
        Expanded(
          // TODO : create a proper text field
          child: AuthField(
            controller: _messageController,
            hintText: 'Message',
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => sendMessage(),
          ),
        ),
        IconButton(
          onPressed: sendMessage,
          icon: FaIcon(FontAwesomeIcons.solidPaperPlane),
        ),
      ],
    );
  }
}
