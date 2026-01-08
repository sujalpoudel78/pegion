import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/pages/home.dart';
import 'package:pegion/pages/login_page.dart';

class AuthGate extends StatelessWidget {
  AuthGate({super.key});

  final AuthController auth = AuthController();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final user = snapshot.data;

        if (user == null) {
          return const LoginPage();
        }
        return const Home();
      },

      // stream: auth.authState,
      // builder: (context, snapshot) {
      //   if (snapshot.hasData) {
      //     return Home();
      //   } else {
      //     return LoginPage();
      //   }
      // },
    );
  }
}
