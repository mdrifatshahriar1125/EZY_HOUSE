import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/property_model.dart';
import 'auth_service.dart';

class PropertyService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add a new property
  static Future<bool> addProperty(PropertyModel property) async {
    try {
      final docRef = _firestore.collection('properties').doc();
      
      // Merge with user details if available
      final user = await AuthService.getUserData();
      final ownerName = user?['fullName'] ?? property.ownerName;
      final ownerAvatar = user?['avatarUrl'] ?? property.ownerAvatar;
      
      final propertyData = property.toMap();
      propertyData['id'] = docRef.id;
      propertyData['ownerName'] = ownerName;
      propertyData['ownerAvatar'] = ownerAvatar;
      propertyData['userId'] = AuthService.currentUser?.uid;
      propertyData['createdAt'] = FieldValue.serverTimestamp();

      await docRef.set(propertyData);
      return true;
    } catch (e) {
      print('Error adding property: $e');
      return false;
    }
  }

  // Get all properties
  static Future<List<PropertyModel>> getProperties() async {
    try {
      final snapshot = await _firestore.collection('properties').orderBy('createdAt', descending: true).get();
      return snapshot.docs.map((doc) => PropertyModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      print('Error getting properties: $e');
      return [];
    }
  }

  // Get properties by current user
  static Future<List<PropertyModel>> getUserProperties() async {
    try {
      final userId = AuthService.currentUser?.uid;
      if (userId == null) return [];

      final snapshot = await _firestore.collection('properties')
          .where('userId', isEqualTo: userId)
          .get();
      return snapshot.docs.map((doc) => PropertyModel.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      print('Error getting user properties: $e');
      return [];
    }
  }

  // Delete property
  static Future<bool> deleteProperty(String propertyId) async {
    try {
      await _firestore.collection('properties').doc(propertyId).delete();
      return true;
    } catch (e) {
      print('Error deleting property: $e');
      return false;
    }
  }
}
