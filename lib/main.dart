import 'package:flutter/material.dart';
import 'package:pegion/app.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:pegion/core/theme/app_theme.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: App(), theme: AppTheme.dark);
  }
}
