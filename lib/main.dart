import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'screens/intro_screen.dart';

void main() => runApp(const SpaceApp());

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const IntroScreen(),
    );
  }
}
