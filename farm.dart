class Farm {
  final String id;
  final String name;
  final String cropType;
  final double sizeInAcres;
  final DateTime plantedDate;
  final String? imagePath;

  Farm({
    required this.id,
    required this.name,
    required this.cropType,
    required this.sizeInAcres,
    required this.plantedDate,
    this.imagePath,
  });
}