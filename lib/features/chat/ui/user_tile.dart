import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UserTile extends StatelessWidget {
  final String name;
  final String email;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const UserTile({
    super.key,
    required this.name,
    required this.email,
    // required this.createdAt,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Theme.of(context).colorScheme.surfaceDim,
        highlightColor: Theme.of(context).colorScheme.surfaceDim,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            // border: Border.all(
            //   color: Theme.of(context).colorScheme.error,
            //   width: 1,
            // ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      // color: Theme.of(context).colorScheme.surfaceDim,
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(
                            context,
                          ).colorScheme.surfaceDim.withAlpha(75),
                          Theme.of(
                            context,
                          ).colorScheme.surfaceBright.withAlpha(75),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: FaIcon(FontAwesomeIcons.solidUser),
                  ),
                  SizedBox(width: 20),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: Theme.of(
                              context,
                            ).textTheme.headlineSmall!.copyWith(fontSize: 18),
                          ),
                          Text(
                            email,
                            style: Theme.of(context).textTheme.headlineSmall!
                                .copyWith(
                                  fontSize: 18,
                                  fontVariations: [FontVariation('wght', 400)],
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '',
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: 18,
                  fontVariations: [FontVariation('wght', 400)],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
