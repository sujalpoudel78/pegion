import 'package:flutter/material.dart';

void showCustomSnackBar(
  BuildContext context, {
  String? label,
  Icon? icon,
  Color? backgroundColor,
}) {
  
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        content: Flex(
          direction: Axis.horizontal,
          children: [
            Padding(padding: const EdgeInsets.all(9.0), child: icon),
            Text(
              label ?? '',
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
      ),
    );
  }
