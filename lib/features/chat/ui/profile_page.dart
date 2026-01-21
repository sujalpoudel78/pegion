import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/chat/ui/details_page.dart';
import 'package:pegion/features/chat/ui/profile_settings_tile.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthController _authController = AuthController();

  Future passwordReset() async {
    try {
      showCustomSnackbar(
        icon: FaIcon(FontAwesomeIcons.check),
        label: 'Check your email to continue',
      );
      _authController.sendPasswordReset();
    } on FirebaseAuthException catch (e) {
      showCustomSnackbar(label: e.toString());
    }
  }

  bool _isSignoutLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Profile',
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                ProfileSettingsTile(
                  label: 'Details',
                  icon: FaIcon(FontAwesomeIcons.solidUser),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailsPage()),
                  ),
                ),
                ProfileSettingsTile(
                  label: 'Reset Password',
                  icon: FaIcon(FontAwesomeIcons.lock),
                  onTap: () => passwordReset(),
                ),
                // TextField() TODO remove this
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
              child: FilledButton(
                onPressed: () async {
                  await signOut();
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  shape: const StadiumBorder(),
                ),
                // onPressed: isLoading ? null : login,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 24, horizontal: 0),
                  child: Stack(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FaIcon(
                          FontAwesomeIcons.arrowRightFromBracket,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 21,
                        ),
                      ),
                      _isSignoutLoading
                          ? SizedBox(
                              height: 21,
                              width: 21,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            )
                          : Text(
                              'SignOut',
                              style: Theme.of(context).textTheme.headlineSmall!
                                  .copyWith(
                                    fontSize: 16,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onPrimary,
                                  ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showCustomSnackbar({String? label, Icon? icon}) {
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

  Future<void> signOut() async {
    setState(() {
      _isSignoutLoading = true;
    });

    await FirebaseAuth.instance.signOut();

    await Future.delayed(Duration(seconds: 1));

    setState(() {
      _isSignoutLoading = false;
    });
  }
}
