import 'package:flutter/material.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/auth/ui/filled_button.dart';
import 'package:pegion/features/auth/ui/social_provider_button.dart';
import 'package:pegion/pages/forgot_pass_page.dart';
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
  bool _isGoogleLoading = false;
  String? _errorMessage;

  // email pass login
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

      if (e.toString().contains('network-request-failed')) {
        setState(() {
          _errorMessage = "Check your network and try again";
        });
      } else if (e.toString().contains('invalid-credential')) {
        setState(() {
          _errorMessage = "Invalid Credentials";
        });
      } else {
        setState(() {
          _errorMessage = e.toString();
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // google login
  void loginWithGoogle() async {
    setState(() {
      _isGoogleLoading = true;
      _errorMessage = null;
    });

    final authService = AuthController();
    try {
      await authService.signInWithGoogle();
      if (mounted) {
        debugPrint('Google Sign-In success');
      }
    } catch (e) {
      debugPrint('Google Sign-In error: $e');
      if (mounted) {
        setState(() {
          _errorMessage = 'Google Sign-In Failed';
        });
      }
    } finally {
      if (mounted) setState(() => _isGoogleLoading = false);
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
                      child: AutofillGroup(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icon/foreground.png',
                              height: 66,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'PEGION',
                              style: Theme.of(context).textTheme.headlineLarge,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Welcome Back",
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            SizedBox(height: 30),
                            AuthField(
                              autofillHints: [AutofillHints.email],
                              textInputAction: TextInputAction.next,
                              controller: _email,
                              hintText: 'Email',
                              errorMessage: _errorMessage,
                            ),
                            SizedBox(height: 15),
                            AuthField(
                              autofillHints: [AutofillHints.password],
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
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                              ),
                            ],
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
                                  builder: (context) => ForgotPassPage(),
                                ),
                              ),
                              child: Text(
                                'Forgot Password?',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall!
                                    .copyWith(
                                      fontSize: 12,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                              ),
                            ),
                            SocialProviderButton(
                              onPressed: loginWithGoogle,
                              isLoading: _isGoogleLoading,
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
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall!
                                    .copyWith(
                                      fontSize: 12,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                              ),
                            ),
                          ],
                        ),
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
