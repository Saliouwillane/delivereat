import 'package:delivereat/models/menu_item.dart';

class Restaurant {
  final String id;
  final String name;
  final String description;
  final String category;
  final String? imageUrl;
  final double rating;
  final int ratingCount;
  final int deliveryFee; // FCFA
  final int deliveryTimeMin; // minutes
  final int deliveryTimeMax; // minutes
  final bool isOpen;
  final String address;
  final List<MenuItem>? menu; // présent seulement sur GET /restaurants/:id

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    this.imageUrl,
    required this.rating,
    required this.ratingCount,
    required this.deliveryFee,
    required this.deliveryTimeMin,
    required this.deliveryTimeMax,
    required this.isOpen,
    required this.address,
    this.menu,
  });

  /// Ex: "25–40 min"
  String get deliveryTimeLabel => '$deliveryTimeMin–$deliveryTimeMax min';

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      imageUrl: json['imageUrl'],
      rating: (json['rating'] ?? 0).toDouble(),
      ratingCount: json['ratingCount'] ?? 0,
      deliveryFee: json['deliveryFee'] ?? 0,
      deliveryTimeMin: json['deliveryTimeMin'] ?? 0,
      deliveryTimeMax: json['deliveryTimeMax'] ?? 0,
      isOpen: json['isOpen'] ?? true,
      address: json['address'] ?? '',
      menu: json['menu'] != null
          ? (json['menu'] as List).map((e) => MenuItem.fromJson(e)).toList()
          : null,
    );
  }
}
