import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  ///  REAL-TIME EVENTS
  Stream<List<EventModel>> getEventsStream() {
    return _db.collection('events').snapshots().map((snapshot) {
      return snapshot.docs
          .map((e) => EventModel.fromJson(e.data(), e.id))
          .toList();
    });
  }

  /// CREATE EVENT
  Future<void> createEvent(EventModel event) async {
    await _db.collection('events').add(event.toJson());
  }

  ///  BOOK SEAT (TRANSACTION - NO OVERBOOKING)
  Future<bool> bookSeat(String eventId) async {
    return await _db.runTransaction((transaction) async {
      final ref = _db.collection('events').doc(eventId);
      final bookingRef = _db.collection('bookings').doc();
      final snapshot = await transaction.get(ref);

      if (!snapshot.exists) throw Exception("Event not found");

      int available = snapshot['availableSeats'];

      if (available <= 0) {
        return false;
      }

      ///  reduce seat safely
      transaction.update(ref, {
        'availableSeats': available - 1,
      });

      ///  create booking record
      transaction.set(bookingRef, {
        'eventId': eventId,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return true;
    });
  }
}