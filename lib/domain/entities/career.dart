enum CareerType {
  technology,
  health,
  law,
  business,
  creative,
  other,
}
class Career {
  
  const Career({
    required this.id,
    required this.title,
    required this.area,
    required this.description,
    required this.iconName,
    required this.colorHex,
    this.isFeatured = false,
    required this.type,
  });

  final String id;
  final String title;
  final String area;
  final String description;
  final String iconName;
  final String colorHex;
  final bool isFeatured;
  final CareerType type;
}