class MenuItem {
  final String id;
  final String restaurantId;
  final String name;
  final String description;
  final int price; // FCFA
  final String section;
  final String? imageUrl;
  final bool available;

  MenuItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.description,
    required this.price,
    required this.section,
    this.imageUrl,
    required this.available,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'].toString(),
      restaurantId: json['restaurantId'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      section: json['section'] ?? 'Autres',
      imageUrl: json['imageUrl'],
      available: json['available'] ?? true,
    );
  }
}
