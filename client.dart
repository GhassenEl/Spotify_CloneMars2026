class Client {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? photoUrl;
  final DateTime birthDate;
  final String address;
  final String city;
  final String postalCode;
  final String country;
  final List<String> animalIds; // IDs des animaux du client
  final List<String> orderIds;
  final DateTime createdAt;
  final bool isActive;

  Client({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.photoUrl,
    required this.birthDate,
    required this.address,
    required this.city,
    required this.postalCode,
    required this.country,
    this.animalIds = const [],
    this.orderIds = const [],
    required this.createdAt,
    this.isActive = true,
  });

  String get fullName => '$firstName $lastName';

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'birthDate': birthDate.toIso8601String(),
      'address': address,
      'city': city,
      'postalCode': postalCode,
      'country': country,
      'animalIds': animalIds,
      'orderIds': orderIds,
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      phone: json['phone'],
      photoUrl: json['photoUrl'],
      birthDate: DateTime.parse(json['birthDate']),
      address: json['address'],
      city: json['city'],
      postalCode: json['postalCode'],
      country: json['country'],
      animalIds: List<String>.from(json['animalIds'] ?? []),
      orderIds: List<String>.from(json['orderIds'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
      isActive: json['isActive'] ?? true,
    );
  }
}