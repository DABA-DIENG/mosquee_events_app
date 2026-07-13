import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String mosqueId;
  final String title;
  final String description;
  final String category;
  final DateTime startDate;
  final String location;
  final String imageUrl;

  Event({
    required this.id,
    required this.mosqueId,
    required this.title,
    required this.description,
    required this.category,
    required this.startDate,
    required this.location,
    required this.imageUrl,
  });

  factory Event.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Event(
      id: doc.id,
      mosqueId: data['mosqueId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      startDate: (data['startDate'] as Timestamp).toDate(),
      location: data['location'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'mosqueId': mosqueId,
      'title': title,
      'description': description,
      'category': category,
      'startDate': Timestamp.fromDate(startDate),
      'location': location,
      'imageUrl': imageUrl,
    };
  }
}