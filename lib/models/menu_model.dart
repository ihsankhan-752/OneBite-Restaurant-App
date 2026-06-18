class RestaurantRef {
  final String id;
  final String name;
  final String address;

  RestaurantRef({required this.id, required this.name, required this.address});

  factory RestaurantRef.fromJson(Map<String, dynamic> json) {
    return RestaurantRef(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'name': name, 'address': address};
  }
}

class MenuModel {
  final String id;
  final RestaurantRef? restaurant;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  MenuModel({
    required this.id,
    this.restaurant,
    required this.name,
    this.description = '',
    required this.price,
    this.image = '',
    this.category = '',
    this.isAvailable = true,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['_id'] ?? '',
      restaurant: json['restaurantId'] is Map
          ? RestaurantRef.fromJson(json['restaurantId'])
          : null,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'restaurantId': restaurant?.toJson(),
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'category': category,
      'isAvailable': isAvailable,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  MenuModel copyWith({
    String? id,
    RestaurantRef? restaurant,
    String? name,
    String? description,
    double? price,
    String? image,
    String? category,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MenuModel(
      id: id ?? this.id,
      restaurant: restaurant ?? this.restaurant,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      image: image ?? this.image,
      category: category ?? this.category,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'MenuModel(id: $id, restaurant: $restaurant, name: $name, '
        'description: $description, price: $price, image: $image, '
        'category: $category, isAvailable: $isAvailable, '
        'createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
