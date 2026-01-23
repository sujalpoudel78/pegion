import 'package:flutter/material.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/auth/ui/filled_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  void register() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    final authService = AuthController();

    if (_email.text.isEmpty || _password.text.isEmpty || _name.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please fill all the given fields';
        _isLoading = false;
      });
      return;
    }

    //only procedd if passwords match
    if (_password.text != _confirmPassword.text) {
      setState(() {
        _errorMessage = 'Passwords do not match';
        _isLoading = false;
      });
      return;
    }

    _errorMessage = await authService.register(
      email: _email.text.trim(),
      password: _password.text.trim(),
      name: _name.text.trim(),
    );

    setState(() {
      _isLoading = false;
    });

    if (_errorMessage == null) {
      // pop so authgate can take over
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: AutofillGroup(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Register Now",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: 15),
                    AuthField(
                      autofillHints: [AutofillHints.name],
                      textInputAction: TextInputAction.next,
                      controller: _name,
                      hintText: 'Display Name',
                      // if it works dont touch it
                      errorMessage: _name.text.isEmpty ? _errorMessage : null,
                    ),
                    SizedBox(height: 15),
                    AuthField(
                      autofillHints: [AutofillHints.email],
                      textInputAction: TextInputAction.next,
                      controller: _email,
                      hintText: 'Email',
                      errorMessage:
                          _errorMessage != null &&
                              !_errorMessage!.contains('Password')
                          ? _errorMessage
                          : null,
                    ),
                    SizedBox(height: 15),
                    AuthField(
                      autofillHints: [AutofillHints.newPassword],
                      textInputAction: TextInputAction.next,
                      controller: _password,
                      hintText: 'Password',
                      obscure: true,
                      errorMessage:
                          _errorMessage != null &&
                              (_errorMessage!.contains('Password') ||
                                  _errorMessage!.contains(
                                    'fill all the given fields',
                                  ))
                          ? _errorMessage
                          : null,
                    ),
                    SizedBox(height: 15),
                    AuthField(
                      autofillHints: [AutofillHints.newPassword],
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => register(),
                      controller: _confirmPassword,
                      hintText: 'Confirm Password',
                      obscure: true,
                      errorMessage:
                          _errorMessage != null &&
                              (_errorMessage!.contains('Password') ||
                                  _errorMessage!.contains(
                                    'fill all the given fields',
                                  ))
                          ? _errorMessage
                          : null,
                    ),
                    SizedBox(height: 15),
                    if (_errorMessage != null) ...[
                      Text(
                        _errorMessage!,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      SizedBox(height: 9),
                    ],
                    authButtonFilled(
                      onPressed: register,
                      text: 'Register',
                      isLoading: _isLoading,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'or',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Satoshi',
                      ),
                    ),
                    // SizedBox(height: 20),
                    // SocialProviderButton(),
                    // SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Login',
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
      ),
    );
  }
}
