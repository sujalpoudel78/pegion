import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SocialProviderButton extends StatelessWidget {
  const SocialProviderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.surfaceBright,
                    ),
                    // backgroundColor: Theme.of(context).colorScheme.surface,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => {},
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
                        Text(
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