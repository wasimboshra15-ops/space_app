import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../data/planets.dart';
import '../models/planet.dart';
import '../widgets/header_bar.dart';
import '../widgets/planet_image.dart';
import '../widgets/red_button.dart';
import 'detail_screen.dart';

/// Screen One.
///
/// Swipe left/right (or use the two red arrows) to change planet. The planet
/// image, the name and the button label animate to their new values with
/// [AnimatedSwitcher], as the design asks.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Duration _duration = Duration(milliseconds: 350);

  /// Earth is the planet shown first, exactly like the design.
  int _index = planets.indexWhere((Planet p) => p.name == 'Earth');

  Planet get _planet => planets[_index];

  void _changePlanet(int delta) {
    setState(() {
      _index = (_index + delta) % planets.length;
      if (_index < 0) {
        _index += planets.length;
      }
    });
  }

  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(planet: _planet)),
    );
  }

  /// Fade + zoom, so a new planet arrives the way the design describes
  /// ("zoom out from center").
  Widget _animated(Widget child) {
    return AnimatedSwitcher(
      duration: _duration,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.center,
        children: [...previous, if (current != null) current],
      ),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1.15, end: 1).animate(animation),
          child: child,
        ),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = _planet;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kScreenPadding),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Stacked header: image + gradient + title + short description.
              HeaderBar(
                imageAsset: planet.imagePath,
                title: 'Explore',
                height: 168,
                borderRadius: 24,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text(
                    'Which planet would you like to explore?',
                    style: kBodyLarge.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              // The planet, changeable with a swipe.
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragEnd: (details) {
                    final velocity = details.primaryVelocity ?? 0;
                    if (velocity < -100) {
                      _changePlanet(1);
                    } else if (velocity > 100) {
                      _changePlanet(-1);
                    }
                  },
                  child: Center(
                    child: _animated(
                      PlanetImage(
                        planet: planet,
                        key: ValueKey<String>(planet.name),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  CircleArrowButton(
                    icon: Icons.arrow_back,
                    onPressed: () => _changePlanet(-1),
                  ),
                  Expanded(
                    child: Center(
                      child: _animated(
                        Text(
                          planet.name,
                          key: ValueKey<String>(planet.name),
                          style: kTitleLarge,
                        ),
                      ),
                    ),
                  ),
                  CircleArrowButton(
                    icon: Icons.arrow_forward,
                    onPressed: () => _changePlanet(1),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _animated(
                RedButton(
                  key: ValueKey<String>('button-${planet.name}'),
                  label: 'Explore ${planet.name}',
                  onPressed: _openDetails,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
