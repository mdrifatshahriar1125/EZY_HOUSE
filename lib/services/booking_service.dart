import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transport_booking_model.dart';
import 'auth_service.dart';

class BookingService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<bool> addBooking(TransportBookingModel booking) async {
    try {
      final docRef = _firestore.collection('transport_bookings').doc();
      final data = booking.toMap();
      data['id'] = docRef.id;
      
      await docRef.set(data);
      return true;
    } catch (e) {
      print('Error adding transport booking: $e');
      return false;
    }
  }

  static Future<List<TransportBookingModel>> getUserBookings() async {
    final userId = AuthService.currentUser?.uid;
    if (userId == null) return [];

    try {
      // Note: Avoid orderBy with where to skip composite index requirement.
      // Sort in Dart instead.
      final snapshot = await _firestore
          .collection('transport_bookings')
          .where('userId', isEqualTo: userId)
          .get();

      final list = snapshot.docs
          .map((doc) => TransportBookingModel.fromMap(doc.data(), doc.id))
          .toList();

      list.sort((a, b) => b.bookingDate.compareTo(a.bookingDate)); // newest first
      return list;
    } catch (e) {
      print('Error getting user bookings: $e');
      return [];
    }
  }
}
