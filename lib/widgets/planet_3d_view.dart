import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

import '../core/theme.dart';
import '../models/planet.dart';

/// The planet's GLB model, rendered with `flutter_3d_controller` as the design
/// asks, so the user can rotate and zoom it with touch.
///
/// If a platform cannot render the model the still image of the same planet is
/// shown instead, so the screen never ends up empty.
class Planet3DView extends StatefulWidget {
  final Planet planet;

  const Planet3DView({super.key, required this.planet});

  @override
  State<Planet3DView> createState() => _Planet3DViewState();
}

class _Planet3DViewState extends State<Planet3DView> {
  bool _modelFailed = false;

  @override
  Widget build(BuildContext context) {
    if (_modelFailed) {
      return Image.asset(
        widget.planet.imagePath,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      );
    }

    return Flutter3DViewer(
      key: ValueKey<String>(widget.planet.modelPath),
      src: widget.planet.modelPath,
      progressBarColor: kRed,
      onError: (String error) {
        if (mounted) {
          setState(() => _modelFailed = true);
        }
      },
    );
  }
}
