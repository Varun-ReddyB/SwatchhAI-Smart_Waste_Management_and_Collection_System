// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  // 🎨 SwachhAI Theme Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF283593);
  static const Color accentColor = Color(0xFFE1BEE7);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pickup Tracking"),
        backgroundColor: primaryColor,
      ),
      body: user == null
          ? const Center(child: Text("User not logged in"))
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('pickup_requests')
                  .where('userId', isEqualTo: user.uid)
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text(
                      "No pickup requests found",
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }

                final requests = snapshot.data!.docs;

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: requests.length,
                  itemBuilder: (context, index) {
                    final data =
                        requests[index].data() as Map<String, dynamic>;

                    return _pickupCard(
                      context,
                      imageUrl: data['imageUrl'],
                      location: data['location'],
                      description: data['description'],
                      status: data['status'],
                      createdAt: data['createdAt'],
                    );
                  },
                );
              },
            ),
    );
  }

  // 📦 Pickup Card
  Widget _pickupCard(
    BuildContext context, {
    required String imageUrl,
    required String location,
    required String description,
    required String status,
    required Timestamp? createdAt,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼 Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            // 📍 Location
            Row(
              children: [
                const Icon(Icons.location_on,
                    size: 18, color: primaryColor),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            if (description != null && description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                "Note: $description",
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],

            const SizedBox(height: 12),

            // 📊 Status Tracker
            _statusTracker(status),

            const SizedBox(height: 8),

            // ⏰ Time
            if (createdAt != null)
              Text(
                "Requested on: ${createdAt.toDate()}",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 🔄 Status Tracker UI
  Widget _statusTracker(String status) {
    Color color;
    IconData icon;

    switch (status) {
      case "Accepted":
        color = Colors.orange;
        icon = Icons.assignment_turned_in;
        break;
      case "Completed":
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      default:
        color = Colors.grey;
        icon = Icons.hourglass_bottom;
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Text(
            "Status: $status",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
