class PetReport {
  const PetReport({
    required this.id,
    required this.name,
    required this.species,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.locationText,
    required this.contactName,
    required this.imageUrl,
    this.isLost = true,
  });

  final String id;
  final String name;
  final String species;
  final String description;
  final double latitude;
  final double longitude;
  final String locationText;
  final String contactName;
  final String imageUrl;
  final bool isLost;
}