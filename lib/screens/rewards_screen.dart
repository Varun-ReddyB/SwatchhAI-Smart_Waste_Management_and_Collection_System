import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  // 🎨 SwachhAI Theme Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF283593);
  static const Color accentColor = Color(0xFFE1BEE7);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Eco Rewards"),
        backgroundColor: primaryColor,
      ),
      body: user == null
          ? const Center(child: Text("User not logged in"))
          : StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                      child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || !snapshot.data!.exists) {
                  return const Center(
                      child: Text("No reward data found"));
                }

                final data =
                    snapshot.data!.data() as Map<String, dynamic>;
                final int points = data['points'] ?? 0;

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _pointsCard(points),
                      const SizedBox(height: 24),
                      _levelCard(points),
                      const SizedBox(height: 24),
                      _howToEarnCard(),
                    ],
                  ),
                );
              },
            ),
    );
  }

  // ⭐ POINTS DISPLAY
  Widget _pointsCard(int points) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [primaryColor, secondaryColor],
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.eco, size: 48, color: Colors.white),
          const SizedBox(height: 12),
          const Text(
            "Your Eco Points",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 6),
          Text(
            "$points",
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // 🏆 LEVEL SYSTEM
  Widget _levelCard(int points) {
    String level;
    double progress;

    if (points < 50) {
      level = "Green Beginner 🌱";
      progress = points / 50;
    } else if (points < 150) {
      level = "Eco Saver ♻️";
      progress = (points - 50) / 100;
    } else {
      level = "Swachh Champion 🏆";
      progress = 1.0;
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Level",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(level),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: accentColor,
              color: primaryColor,
              minHeight: 8,
            ),
          ],
        ),
      ),
    );
  }

  // 📘 HOW TO EARN POINTS
  Widget _howToEarnCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "How to Earn Eco Points",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            ListTile(
              leading: Icon(Icons.camera_alt, color: primaryColor),
              title: Text("Request Waste Pickup"),
              subtitle: Text("+10 points"),
            ),
            ListTile(
              leading: Icon(Icons.check_circle, color: primaryColor),
              title: Text("Pickup Completed"),
              subtitle: Text("+20 points"),
            ),
            ListTile(
              leading: Icon(Icons.repeat, color: primaryColor),
              title: Text("Regular Participation"),
              subtitle: Text("Bonus points (future)"),
            ),
          ],
        ),
      ),
    );
  }
}
