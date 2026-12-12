import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Colours, straight from the design spec.
const kBlack = Color(0xFF0E0E0E);
const kWhite = Color(0xFFFFFFFF);
const kRed = Color(0xFFEE403D);

/// "The Screen Have Padding of 16 in horizontal axis"
const double kScreenPadding = 16;

// Text sizes, straight from the design spec:
// Page Title 48 bold white, Title Large 24 bold white,
// Body Large 16 regular white, button text 20 bold white.
final TextStyle kPageTitle = GoogleFonts.spaceGrotesk(
  textStyle: const TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: kWhite,
    height: 1.05,
  ),
);

final TextStyle kTitleLarge = GoogleFonts.spaceGrotesk(
  textStyle: const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: kWhite,
  ),
);

final TextStyle kBodyLarge = GoogleFonts.spaceGrotesk(
  textStyle: const TextStyle(
    fontSize: 16,
    color: kWhite,
    height: 1.5,
  ),
);

final TextStyle kButtonText = GoogleFonts.spaceGrotesk(
  textStyle: const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: kWhite,
  ),
);

ThemeData buildTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: kBlack,
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(primary: kRed, surface: kBlack),
  );
  return base.copyWith(
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme)
        .apply(bodyColor: kWhite, displayColor: kWhite),
    // "Elevated Button Background Color Red, Padding 16, Elevation 0,
    //  Border Radius Circular"
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kRed,
        foregroundColor: kWhite,
        elevation: 0,
        padding: const EdgeInsets.all(16),
        textStyle: kButtonText,
        shape: const StadiumBorder(),
      ),
    ),
  );
}
