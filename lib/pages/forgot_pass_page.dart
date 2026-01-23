import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/auth_field.dart';
import 'package:pegion/features/auth/ui/filled_button.dart';
import 'package:pegion/features/chat/ui/custom_snackbar.dart';

class ForgotPassPage extends StatefulWidget {
  const ForgotPassPage({super.key});

  @override
  State<ForgotPassPage> createState() => _ForgotPassPageState();
}

class _ForgotPassPageState extends State<ForgotPassPage> {
  final AuthController _authController = AuthController();
  final TextEditingController _emailController = TextEditingController();
  bool _isloading = false;

  Future<void> sendResetEmail() async {
    setState(() {
      _isloading = true;
    });
    try {
      await _authController.sendPasswordReset(_emailController.text.trim());
      showCustomSnackBar(
        context,
        label: 'Check your email to continue',
        icon: FaIcon(FontAwesomeIcons.solidCircleCheck),
      );
    } catch (e) {
      debugPrint(e.toString());
    }
    setState(() {
      _isloading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'Forgot Password',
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 30),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AuthField(
              controller: _emailController,
              hintText: 'Enter your email',
            ),
            SizedBox(height: 20),
            authButtonFilled(
              isLoading: _isloading,
              onPressed: () async {
                await sendResetEmail();
              },
              text: 'Send Reset Email',
            ),
          ],
        ),
      ),
    );
  }
}
