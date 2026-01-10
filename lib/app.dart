import 'package:flutter/material.dart';
import 'package:pegion/core/theme/app_theme.dart';
import 'package:pegion/features/auth/auth_gate.dart';
import 'package:pegion/features/chat/ui/chat_screen.dart';
import 'package:pegion/pages/home.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'PEGION', theme: AppTheme.dark, home: Home());
  }
}
