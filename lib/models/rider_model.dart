class RiderModel {
  final String id;
  final String name;
  final String email;
  final String phone;

  RiderModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) {
    return RiderModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}
