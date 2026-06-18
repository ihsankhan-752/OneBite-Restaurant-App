class RestaurantOrderItemModel {
  final String menuId;
  final String name;
  final double price;
  final int quantity;
  final String image;

  RestaurantOrderItemModel({
    required this.menuId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });

  factory RestaurantOrderItemModel.fromJson(Map<String, dynamic> json) {
    return RestaurantOrderItemModel(
      menuId: json['menuId'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      image: json['image'] ?? '',
    );
  }
}

class RestaurantOrderModel {
  final String id;
  final String userId;
  final String restaurantId;
  final List<RestaurantOrderItemModel> items;
  final double totalAmount;
  final double deliveryFee;
  final String orderStatus;
  final String paymentMethod;
  final String paymentStatus;
  final String deliveryAddress;
  final String? riderId;
  final DateTime createdAt;

  RestaurantOrderModel({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.items,
    required this.totalAmount,
    required this.deliveryFee,
    required this.orderStatus,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.deliveryAddress,
    this.riderId,
    required this.createdAt,
  });

  factory RestaurantOrderModel.fromJson(Map<String, dynamic> json) {
    return RestaurantOrderModel(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      restaurantId: json['restaurantId'] ?? '',
      items: (json['items'] as List? ?? [])
          .map((item) => RestaurantOrderItemModel.fromJson(item))
          .toList(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      deliveryFee: (json['deliveryFee'] ?? 0).toDouble(),
      orderStatus: json['orderStatus'] ?? 'pending',
      paymentMethod: json['paymentMethod'] ?? 'cash',
      paymentStatus: json['paymentStatus'] ?? 'pending',
      deliveryAddress: json['deliveryAddress'] ?? '',
      riderId: json['riderId'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }
}
