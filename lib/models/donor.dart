class Donor {
  final String id, name, gender, bloodGroup, phone, email, location,
      lastDonation;
  final int age, totalDonations;
  bool isAvailable;

  Donor({
    required this.id, required this.name, required this.age,
    required this.gender, required this.bloodGroup, required this.phone,
    required this.email, required this.location, required this.isAvailable,
    required this.lastDonation, required this.totalDonations,
  });

  Map<String, dynamic> toMap() => {
    'id': id, 'name': name, 'age': age, 'gender': gender,
    'bloodGroup': bloodGroup, 'phone': phone, 'email': email,
    'location': location, 'isAvailable': isAvailable,
    'lastDonation': lastDonation, 'totalDonations': totalDonations,
  };

  factory Donor.fromMap(Map<String, dynamic> m) => Donor(
    id: m['id'] ?? '', name: m['name'] ?? '', age: m['age'] ?? 0,
    gender: m['gender'] ?? 'Not set', bloodGroup: m['bloodGroup'] ?? '',
    phone: m['phone'] ?? '', email: m['email'] ?? '',
    location: m['location'] ?? '', isAvailable: m['isAvailable'] ?? true,
    lastDonation: m['lastDonation'] ?? 'Never', totalDonations: m['totalDonations'] ?? 0,
  );

  String get firstLetter => name.isNotEmpty ? name[0].toUpperCase() : '?';
}