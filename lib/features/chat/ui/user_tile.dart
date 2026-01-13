import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UserTile extends StatelessWidget {
  final String name;
  final String email;
  final void Function()? onTap;

  const UserTile({
    super.key,
    required this.name,
    required this.email,
    // required this.createdAt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Theme.of(context).colorScheme.surfaceDim,
        highlightColor: Colors.transparent,
        onTap: onTap,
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
                name,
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
