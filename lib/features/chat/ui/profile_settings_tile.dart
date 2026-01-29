import 'package:flutter/material.dart';

class ProfileSettingsTile extends StatelessWidget {
  final Color? textColor;
  final String label;
  final Icon icon;
  final VoidCallback? onTap;
  const ProfileSettingsTile({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Theme.of(context).colorScheme.surfaceDim,
      highlightColor: Theme.of(context).colorScheme.surfaceDim,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 27, horizontal: 20),
        // decoration: BoxDecoration(
        //   border: Border.all(color: Colors.red),
        // ),
        child: Row(
          children: [
            icon,
            SizedBox(width: 20),
            Text(
              label,
              style: TextStyle(
                fontSize: 18,
                color: textColor,
                fontVariations: [FontVariation('wght', 600)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
