class Planet {
  final String name;
  final String title;
  final String about;
  final String image; // file name inside assets/images/
  final String model; // file name inside assets/models/
  final double distanceFromSunKm;
  final double dayLengthHours;
  final double orbitalPeriodYears;
  final double radiusKm;
  final String mass; // kg, kept as text because of scientific notation
  final double gravity;
  final String surfaceArea; // km², kept as text

  const Planet({
    required this.name,
    required this.title,
    required this.about,
    required this.image,
    required this.model,
    required this.distanceFromSunKm,
    required this.dayLengthHours,
    required this.orbitalPeriodYears,
    required this.radiusKm,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });

  String get imagePath => 'assets/images/$image';
  String get modelPath => 'assets/models/$model';
}
