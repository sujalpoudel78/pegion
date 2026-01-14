import 'package:flutter/material.dart';

class ChatBubble extends StatefulWidget {
  final String message;
  final bool isCurrenUser;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrenUser,
  });

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> with SingleTickerProviderStateMixin{


  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.isCurrenUser
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.surfaceBright,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.symmetric(vertical: 1.2, horizontal: 9),
      padding: EdgeInsets.all(9),
      child: Text(
        widget.message,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: widget.isCurrenUser
              ? Theme.of(context).colorScheme.onPrimary
              : null,
          fontSize: 18,
        ),
      ),
    );
  }
}
