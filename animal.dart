class Animal {
  final String id;
  final String clientId;
  final String name;
  final String type; // 'dog', 'cat', 'bird', etc.
  final String breed;
  final DateTime birthDate;
  final double weight;
  final String gender; // 'male', 'female'
  final bool isSterilized;
  final List<Vaccine> vaccines;
  final String? photoUrl;
  final String? microchipNumber;
  final List<String> medicalHistory;
  final DateTime createdAt;

  Animal({
    required this.id,
    required this.clientId,
    required this.name,
    required this.type,
    required this.breed,
    required this.birthDate,
    required this.weight,
    required this.gender,
    this.isSterilized = false,
    this.vaccines = const [],
    this.photoUrl,
    this.microchipNumber,
    this.medicalHistory = const [],
    required this.createdAt,
  });

  int get age {
    final now = DateTime.now();
    final difference = now.difference(birthDate);
    return (difference.inDays / 365).floor();
  }
}

class Vaccine {
  final String name;
  final DateTime date;
  final DateTime nextDueDate;
  final String veterinarian;
  final String? batchNumber;

  Vaccine({
    required this.name,
    required this.date,
    required this.nextDueDate,
    required this.veterinarian,
    this.batchNumber,
  });

  bool get isExpired => DateTime.now().isAfter(nextDueDate);
}