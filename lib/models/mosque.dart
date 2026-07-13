import 'package:cloud_firestore/cloud_firestore.dart';

class Mosque {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String description;
  final String imageUrl;

  Mosque({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.description,
    required this.imageUrl,
  });

  factory Mosque.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Mosque(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'phone': phone,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}