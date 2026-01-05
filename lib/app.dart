import 'package:flutter/material.dart';
import 'package:pegion/core/theme/app_theme.dart';
import 'package:pegion/pages/login_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PEGION',
      theme: AppTheme.dark,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
      },
    );
  }
}
