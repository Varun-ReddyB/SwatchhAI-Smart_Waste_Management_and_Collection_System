import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 👤 Create user profile
  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _db.collection('users').doc(uid).set({
      "username": name,
      "email": email,
      "role": "user",
      "points": 0,
      "pickups": 0,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  // 🚛 Create pickup request
  Future<void> createPickupRequest(Map<String, dynamic> data) async {
    await _db.collection('pickup_requests').add(data);
  }

  // 🎁 Update points
  Future<void> updatePoints(String uid, int points) async {
    await _db.collection('users').doc(uid).update({
      "points": FieldValue.increment(points),
    });
  }
}
