import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Pegionsss",
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
    );
  }
}
