import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign up user with Email, Password, Full Name and Phone
  static Future<String?> signUpUser({
    required String fullName,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      // 1. Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Save additional user data to Firestore
      if (userCredential.user != null) {
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'uid': userCredential.user!.uid,
          'fullName': fullName,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
          'avatarUrl': '', // Default empty avatar
          'phone': phone,
        }).timeout(const Duration(seconds: 10), onTimeout: () {
          throw Exception('Database connection timed out. Make sure Cloud Firestore is created in Firebase Console.');
        });
        return 'success';
      }
      return 'Unknown error occurred';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        return 'The account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        return 'The email address is not valid.';
      }
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  // Login user
  static Future<String?> loginUser({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return 'success';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password provided.';
      } else if (e.code == 'invalid-email') {
        return 'Invalid email address.';
      }
      return e.message ?? 'Authentication failed';
    } catch (e) {
      return e.toString();
    }
  }

  // Check if user is logged in
  static User? get currentUser => _auth.currentUser;

  // Sign out user
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get current user data from Firestore
  static Future<Map<String, dynamic>?> getUserData() async {
    if (currentUser == null) return null;
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(currentUser!.uid).get();
      if (doc.exists) {
        return doc.data() as Map<String, dynamic>?;
      }
    } catch (e) {
      print('Error getting user data: $e');
    }
    return null;
  }

  // Update user data in Firestore
  static Future<bool> updateUserData(Map<String, dynamic> data) async {
    if (currentUser == null) return false;
    try {
      await _firestore.collection('users').doc(currentUser!.uid).update(data);
      return true;
    } catch (e) {
      print('Error updating user data: $e');
      return false;
    }
  }
}
