import 'package:cloud_firestore/cloud_firestore.dart';

class PickupModel {
  final String id;
  final String userId;
  final String imageUrl;
  final String location;
  final String description;
  final String status;
  final Timestamp createdAt;

  PickupModel({
    required this.id,
    required this.userId,
    required this.imageUrl,
    required this.location,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory PickupModel.fromMap(String id, Map<String, dynamic> data) {
    return PickupModel(
      id: id,
      userId: data['userId'],
      imageUrl: data['imageUrl'],
      location: data['location'],
      description: data['description'] ?? '',
      status: data['status'],
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'imageUrl': imageUrl,
      'location': location,
      'description': description,
      'status': status,
      'createdAt': createdAt,
    };
  }
}
