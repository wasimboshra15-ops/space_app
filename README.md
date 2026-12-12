# Space app

A Flutter app to explore the solar system: pick a planet, read about it, and
spin its 3D model. Built from the "Space" Figma design for the Route Mobile
Diploma, Task Four.

## Run it

```bash
flutter pub get
flutter run
```

The project already contains the Android and iOS folders, so there is no
`flutter create` step. Needs Flutter 3.27 or newer (built and tested on
Flutter 3.50.2 / Dart 3.14).

There is also a web folder, so `flutter run -d chrome` gives a quick preview
without a phone.

## Screens

1. **Intro** (`lib/screens/intro_screen.dart`): full-bleed planet image, the
   page title "Explore The Universe", and the red Explore button.
2. **Home** (`lib/screens/home_screen.dart`): stacked header with the planet
   image and "Which planet would you like to explore?", the planet itself, the
   two red arrows, and "Explore {Planet}". Swipe the planet or use the arrows;
   the image, name and button animate to the new planet.
3. **Details** (`lib/screens/detail_screen.dart`): stacked-layer app bar (planet
   image + gradient, name on top, planet title at the bottom, back button), the
   planet's 3D model, the About text, and the seven data rows.

## Design values used

- Colours: black `#0E0E0E`, white `#FFFFFF`, red `#EE403D`.
- Text: page title 48 bold, title large 24 bold, body large 16, button text 20 bold.
- Buttons: red background, padding 16, elevation 0, circular radius; circular
  action buttons are red with a white icon of size 22.
- Screens use 16 of horizontal padding.

## Data and assets

- Planet facts come from the project's "Solar System Data" sheet, transcribed
  in `lib/data/planets.dart`. The About texts are the sheet's own wording.
  Note: in the sheet the Mercury row's About cell repeats the Sun's paragraph,
  so the app shows it that way.
- `assets/images/` holds the nine planet PNGs and `assets/models/` the nine GLB
  models, both from the project's Drive folders.
- The 3D models are rendered with `flutter_3d_controller`, as the design asks.
  If a platform cannot render a model, that screen falls back to the planet
  image.
- The app uses the Space Grotesk font through `google_fonts`, which downloads
  the font on first run, so the first launch needs internet.

## Layout

```
lib/
  main.dart
  core/theme.dart            colours, text styles, button theme
  models/planet.dart
  data/planets.dart
  screens/intro_screen.dart
  screens/home_screen.dart
  screens/detail_screen.dart
  widgets/header_bar.dart    stacked-layer app bar
  widgets/planet_image.dart
  widgets/planet_3d_view.dart
  widgets/red_button.dart
assets/images/               planet PNGs
assets/models/               planet GLB models
```
