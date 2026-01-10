import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/auth/ui/filled_button.dart';
import 'package:pegion/pages/register_page.dart';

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
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 420),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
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
                          AuthField(
                            textInputAction: TextInputAction.next,
                            controller: _email,
                            hintText: 'Email',
                            errorMessage: _errorMessage,
                          ),
                          SizedBox(height: 15),
                          AuthField(
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => login(),
                            controller: _password,
                            hintText: 'Password',
                            obscure: true,
                            errorMessage: _errorMessage,
                          ),
                          SizedBox(height: 15),
                          authButtonFilled(
                            onPressed: login,
                            text: 'Login',
                            isLoading: _isLoading,
                          ),
                          if (_errorMessage != null) ...[
                            SizedBox(height: 12),
                            Text(
                              _errorMessage!,
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                            ),
                          ],
                          SizedBox(height: 30),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: Theme.of(
                                  context,
                                ).colorScheme.surfaceBright,
                              ),
                              // backgroundColor: Theme.of(context).colorScheme.surface,
                              shape: const StadiumBorder(),
                            ),
                            onPressed: () => {},
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                vertical: 21,
                                horizontal: 0,
                              ),
                              child: Stack(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                alignment: Alignment.center,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: FaIcon(
                                      FontAwesomeIcons.google,
                                      size: 21,
                                    ),
                                  ),
                                  Text(
                                    'Continue With Google',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall!
                                        .copyWith(fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          TextButton(
                            style: ButtonStyle(
                              overlayColor: WidgetStatePropertyAll(
                                Colors.transparent,
                              ),
                              splashFactory: NoSplash.splashFactory,
                            ),
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterPage(),
                              ),
                            ),
                            child: Text(
                              'Register',
                              style: Theme.of(
                                context,
                              ).textTheme.headlineSmall!.copyWith(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
