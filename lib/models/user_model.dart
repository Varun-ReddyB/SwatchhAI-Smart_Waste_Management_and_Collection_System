class UserModel {
  final String uid;
  final String username;
  final String email;
  final String role;
  final int points;
  final int pickups;

  UserModel({
    required this.uid,
    required this.username,
    required this.email,
    required this.role,
    required this.points,
    required this.pickups,
  });

  // 🔄 Convert Firestore → Dart object
  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    return UserModel(
      uid: uid,
      username: data['username'] ?? '',
      email: data['email'] ?? '',
      role: data['role'] ?? 'user',
      points: data['points'] ?? 0,
      pickups: data['pickups'] ?? 0,
    );
  }

  // 🔁 Convert Dart object → Firestore
  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'role': role,
      'points': points,
      'pickups': pickups,
    };
  }
}
