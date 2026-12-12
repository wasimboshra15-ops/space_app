import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../widgets/red_button.dart';
import 'home_screen.dart';

/// Screen Zero.
///
/// Design: "The Screen Have 3 Layers Stacked Together:
/// Layer One: Image that Fit All the screen width and height,
/// Layer Two: Text titled centered in the screen,
/// Layer Three: Button Aligned in the bottom of the screen."
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  /// The hero planet of the design (a red planet).
  static const String _heroImage = 'assets/images/mars.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Layer one: the image, full width and height.
          Image.asset(
            _heroImage,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(color: kBlack),
          ),
          // Keeps the white title readable on top of the image.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xCC0E0E0E), Color(0x550E0E0E), Color(0xCC0E0E0E)],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kScreenPadding,
                vertical: 24,
              ),
              child: Column(
                children: [
                  // Layer two: the title, centered.
                  Expanded(
                    child: Center(
                      child: Text(
                        'Explore The Universe',
                        textAlign: TextAlign.center,
                        style: kPageTitle,
                      ),
                    ),
                  ),
                  // Layer three: the button, at the bottom.
                  RedButton(
                    label: 'Explore',
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
