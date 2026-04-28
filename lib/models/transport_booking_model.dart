import 'package:cloud_firestore/cloud_firestore.dart';

class TransportBookingModel {
  final String id;
  final String userId;
  final String driverId;
  final String driverName;
  final String transportType;
  final double charge;
  final DateTime bookingDate;
  final String status; // 'Pending', 'Confirmed', 'Completed', 'Cancelled'

  TransportBookingModel({
    required this.id,
    required this.userId,
    required this.driverId,
    required this.driverName,
    required this.transportType,
    required this.charge,
    required this.bookingDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'driverId': driverId,
      'driverName': driverName,
      'transportType': transportType,
      'charge': charge,
      'bookingDate': Timestamp.fromDate(bookingDate),
      'status': status,
    };
  }

  factory TransportBookingModel.fromMap(Map<String, dynamic> map, String id) {
    return TransportBookingModel(
      id: id,
      userId: map['userId'] ?? '',
      driverId: map['driverId'] ?? '',
      driverName: map['driverName'] ?? '',
      transportType: map['transportType'] ?? '',
      charge: (map['charge'] ?? 0).toDouble(),
      bookingDate: (map['bookingDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'Pending',
    );
  }
}
