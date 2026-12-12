import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Full-width red button: label centered, arrow on the trailing edge.
///
/// Design: "Elevated Button Background Color Red, Padding 16, Elevation 0,
/// Border Radius Circular", text 20 bold white, icon `arrow_right`.
class RedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  const RedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.arrow_right,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Text(label, textAlign: TextAlign.center),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Icon(icon, size: 24, color: kWhite),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small red circle with a white icon (icon size 22), used for back / next.
class CircleArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final double size;

  const CircleArrowButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: kRed,
          foregroundColor: kWhite,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
        ),
        child: Icon(icon, size: 22, color: kWhite),
      ),
    );
  }
}
