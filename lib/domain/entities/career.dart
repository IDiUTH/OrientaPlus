class Career {
  const Career({
    required this.id,
    required this.title,
    required this.area,
    required this.description,
    required this.iconName,
    required this.colorHex,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String area;
  final String description;
  final String iconName;
  final String colorHex;
  final bool isFeatured;
}