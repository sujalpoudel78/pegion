import 'package:flutter/material.dart';
import 'package:pegion/core/theme/app_theme.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/pages/home.dart';
import 'package:pegion/pages/login_page.dart';

class App extends StatelessWidget {
  App({super.key});

  final AuthController auth = AuthController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PEGION',
      theme: AppTheme.dark,
      home: StreamBuilder(
        stream: auth.authState,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Home();
          } else {
            return LoginPage();
          }
        },
      ),
    );
  }
}
