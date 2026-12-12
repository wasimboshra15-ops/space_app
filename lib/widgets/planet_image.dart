import 'package:flutter/material.dart';
import '../models/planet.dart';

/// Planet PNG, with a plain icon if the file is missing from assets.
class PlanetImage extends StatelessWidget {
  final Planet planet;

  const PlanetImage({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      planet.imagePath,
      fit: BoxFit.contain,
      semanticLabel: '${planet.name} image',
      errorBuilder: (_, __, ___) =>
          const Center(child: Icon(Icons.public, size: 96, color: Colors.white38)),
    );
  }
}
