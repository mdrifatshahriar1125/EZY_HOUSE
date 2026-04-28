import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaction_model.dart';
import 'auth_service.dart';

class TransactionService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<bool> addTransaction(TransactionModel txn) async {
    try {
      final docRef = _firestore.collection('transactions').doc();
      final data = txn.toMap();
      data['id'] = docRef.id;
      
      await docRef.set(data);
      return true;
    } catch (e) {
      print('Error adding transaction: $e');
      return false;
    }
  }

  static Future<List<TransactionModel>> getUserTransactions() async {
    final userId = AuthService.currentUser?.uid;
    if (userId == null) return [];

    try {
      // Note: Avoid orderBy with where to skip composite index requirement.
      // Sort in Dart instead.
      final snapshot = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: userId)
          .get();

      final list = snapshot.docs
          .map((doc) => TransactionModel.fromMap(doc.data(), doc.id))
          .toList();

      list.sort((a, b) => b.date.compareTo(a.date)); // newest first
      return list;
    } catch (e) {
      print('Error getting user transactions: $e');
      return [];
    }
  }
}
