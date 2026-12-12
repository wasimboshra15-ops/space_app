import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../models/planet.dart';
import '../widgets/header_bar.dart';
import '../widgets/planet_3d_view.dart';
import '../widgets/red_button.dart';

/// Screen Two.
///
/// Stacked-layer app bar (the planet's image + gradient, the planet name on
/// top, the planet title at the bottom), then the 3D model, the About text and
/// the seven data rows from the sheet.
class DetailScreen extends StatelessWidget {
  final Planet planet;

  const DetailScreen({super.key, required this.planet});

  // 23.0 -> "23", 23.93 -> "23.93": the design shows plain numbers.
  String _n(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : '$v';

  @override
  Widget build(BuildContext context) {
    final stats = <String>[
      'Distance from Sun (km) : ${_n(planet.distanceFromSunKm)}',
      'Length of Day (hours) : ${_n(planet.dayLengthHours)}',
      'Orbital Period (Earth years) : ${_n(planet.orbitalPeriodYears)}',
      'Radius (km) : ${_n(planet.radiusKm)}',
      'Mass (kg) : ${planet.mass}',
      'Gravity (m/s²) : ${_n(planet.gravity)}',
      'Surface Area (km²) : ${planet.surfaceArea}',
    ];

    return Scaffold(
      body: Column(
        children: [
          HeaderBar(
            imageAsset: planet.imagePath,
            title: planet.name,
            subtitle: planet.title,
            height: 208,
            leading: CircleArrowButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                kScreenPadding,
                0,
                kScreenPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 260,
                    child: Planet3DView(planet: planet),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151515),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('About', style: kTitleLarge),
                        const SizedBox(height: 8),
                        Text(planet.about, style: kBodyLarge),
                        const SizedBox(height: 16),
                        for (final stat in stats)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              stat,
                              style: const TextStyle(
                                fontSize: 13,
                                color: kWhite,
                                height: 1.6,
                              ),
                            ),
                          ),
                      ],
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
