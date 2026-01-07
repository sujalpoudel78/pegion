import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  void login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final authService = AuthController();
    try {
      await authService.signInWithEmailAndPassword(
        _email.text.trim(),
        _password.text.trim(),
      );
    } catch (e) {
      debugPrint(e.toString());
      setState(() {
        _errorMessage = "Invalid Credentials";
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'PEGION',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                SizedBox(height: 30),
                Text(
                  "Welcome Back",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: 30),
                TextField(
                  controller: _email,
                  decoration: InputDecoration(
                    hint: Text(
                      "Email",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    hintStyle: Theme.of(context).textTheme.bodySmall,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  obscureText: true,
                  controller: _password,
                  decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: Theme.of(context).textTheme.bodySmall,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide(
                        color: _errorMessage != null
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.surfaceDim,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: _isLoading ? null : login,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 21, horizontal: 0),
                    child: Center(
                      child: _isLoading
                          ? SizedBox(
                              height: 21,
                              width: 21,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              'Login',
                              style: Theme.of(context).textTheme.headlineSmall!
                                  .copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                            ),
                    ),
                  ),
                ),
                if (_errorMessage != null) ...[
                  SizedBox(height: 12),
                  Text(
                    _errorMessage!,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                SizedBox(height: 30),
                OutlinedButton(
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
