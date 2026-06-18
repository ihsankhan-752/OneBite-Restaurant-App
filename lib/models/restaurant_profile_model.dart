class RestaurantProfileModel {
  final String id;
  final String name;
  final String description;
  final String logo;
  final String address;
  final bool isApproved;
  final bool isOpen;

  RestaurantProfileModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.address,
    required this.isApproved,
    required this.isOpen,
  });

  factory RestaurantProfileModel.fromJson(Map<String, dynamic> json) {
    return RestaurantProfileModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      logo: json['logo'] ?? '',
      address: json['address'] ?? '',
      isApproved: json['isApproved'] ?? false,
      isOpen: json['isOpen'] ?? true,
    );
  }
}
