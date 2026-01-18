import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialProviderButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback? onPressed;
  const SocialProviderButton({
    super.key,
    required this.onPressed,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Theme.of(context).colorScheme.surfaceBright),
        // backgroundColor: Theme.of(context).colorScheme.surface,
        shape: const StadiumBorder(),
      ),
      onPressed: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 21, horizontal: 0),
        child: Stack(
          // mainAxisAlignment: MainAxisAlignment.center,
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: FaIcon(FontAwesomeIcons.google, size: 21),
            ),
            isLoading
                ? SizedBox(
                    height: 21,
                    width: 21,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Continue With Google',
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall!.copyWith(fontSize: 16),
                  ),
          ],
        ),
      ),
    );
  }
}
