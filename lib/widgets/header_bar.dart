import 'package:flutter/material.dart';

import '../core/theme.dart';

/// The stacked-layer app bar from the design: the planet's own image as the
/// background layer, a dark gradient on top of it, a centered title, an
/// optional leading widget (the back button) and an optional subtitle with a
/// divider under it.
///
/// On Screen One it is drawn as a rounded card; on Screen Two it runs edge to
/// edge.
class HeaderBar extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? child;
  final double height;
  final double borderRadius;

  const HeaderBar({
    super.key,
    required this.imageAsset,
    required this.title,
    this.subtitle,
    this.leading,
    this.child,
    this.height = 190,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Layer one: the planet image.
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: Image.asset(
                imageAsset,
                key: ValueKey<String>(imageAsset),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, __, ___) =>
                    const ColoredBox(color: Color(0xFF1A1F2B)),
              ),
            ),
            // Layer two: gradient so the titles stay readable.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: subtitle == null
                      ? const [Color(0x990E0E0E), Color(0xE60E0E0E)]
                      : const [
                          Color(0x990E0E0E),
                          Color(0x330E0E0E),
                          Color(0xE60E0E0E),
                          Color(0xFF0E0E0E),
                        ],
                  stops: subtitle == null
                      ? null
                      : const [0, 0.35, 0.8, 1],
                ),
              ),
            ),
            // Layer three: the titles.
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 44,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: kTitleLarge,
                          ),
                          if (leading != null)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: leading,
                            ),
                        ],
                      ),
                    ),
                    if (child != null) child!,
                    const Spacer(),
                    if (subtitle != null) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(subtitle!, style: kTitleLarge),
                      ),
                      const SizedBox(height: 14),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0x66FFFFFF),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
