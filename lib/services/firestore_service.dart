import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event.dart';

class FirestoreService {
  final CollectionReference _eventsRef =
  FirebaseFirestore.instance.collection('events');

  // Récupérer tous les événements en temps réel, triés par date
  Stream<List<Event>> getEvents() {
    return _eventsRef
        .orderBy('startDate', descending: false)
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((doc) => Event.fromFirestore(doc)).toList());
  }

  // Ajouter un nouvel événement
  Future<void> addEvent(Event event) async {
    await _eventsRef.add(event.toMap());
  }

  // Supprimer un événement
  Future<void> deleteEvent(String eventId) async {
    await _eventsRef.doc(eventId).delete();
  }

  // Modifier un événement
  Future<void> updateEvent(Event event) async {
    await _eventsRef.doc(event.id).update(event.toMap());
  }
}