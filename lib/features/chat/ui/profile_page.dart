import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/auth_gate.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/chat/ui/custom_snackbar.dart';
import 'package:pegion/features/chat/ui/details_page.dart';
import 'package:pegion/features/chat/ui/profile_settings_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthController _authController = AuthController();

  Future passwordReset() async {
    try {
      await _authController.sendPasswordReset(
        FirebaseAuth.instance.currentUser!.email!,
      );
      showCustomSnackBar(
        context,
        icon: FaIcon(FontAwesomeIcons.check),
        label: 'Check your email to continue',
      );
    } on FirebaseAuthException catch (e) {
      showCustomSnackBar(context, label: e.toString());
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
                ProfileSettingsTile(
                  label: 'Delete Account',
                  textColor: Theme.of(context).colorScheme.error,
                  icon: FaIcon(
                    FontAwesomeIcons.trash,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('Are you sure?'),
                        content: SingleChildScrollView(
                          child: ListBody(
                            children: [
                              Text(
                                'This will delete your account but not your chats',
                              ),
                              SizedBox(height: 5),
                              Text(
                                'To delete your chats, manually delete every chat in the home page',
                              ),
                              SizedBox(height: 5),
                              Text(
                                'This action cannot be undone',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  // color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('No'),
                          ),
                          TextButton(
                            onPressed: () async {
                              await _authController.deleteAccount();
                              if (mounted) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (_) => AuthGate()),
                                  (_) => false,
                                );
                              }
                            },
                            child: Text(
                              'Yes',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                // TextField() TODO remove this
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
              child: FilledButton(
                onPressed: () async {
                  await signOut();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => AuthGate()),
                    (route) => false,
                  );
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
                      _isSignoutLoading
                          ? SizedBox()
                          : Align(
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

  Future<void> signOut() async {
    setState(() {
      _isSignoutLoading = true;
    });

    await FirebaseAuth.instance.signOut();

    setState(() {
      _isSignoutLoading = false;
    });
  }
}
