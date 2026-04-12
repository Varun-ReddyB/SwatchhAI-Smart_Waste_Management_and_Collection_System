import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // 🎨 SwachhAI Theme Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF283593);
  static const Color accentColor = Color(0xFFE1BEE7);

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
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
                      child: Text("Profile data not found"));
                }

                final data =
                    snapshot.data!.data() as Map<String, dynamic>;

                final String name =
                    data['username'] ?? user.displayName ?? "User";
                final String email =
                    data['email'] ?? user.email ?? "Not available";
                final int points = data['points'] ?? 0;
                final int pickups = data['pickups'] ?? 0;

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _profileHeader(name, email),
                      const SizedBox(height: 24),
                      _statsRow(points, pickups),
                      const SizedBox(height: 24),
                      _optionsCard(context),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () => _logout(context),
                        icon: const Icon(Icons.logout),
                        label: const Text("Logout"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          minimumSize:
                              const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  // 👤 PROFILE HEADER
  Widget _profileHeader(String name, String email) {
    return Column(
      children: [
        CircleAvatar(
          radius: 45,
          backgroundColor: accentColor,
          child: const Icon(Icons.person,
              size: 50, color: primaryColor),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: const TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          email,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  // 📊 STATS ROW
  Widget _statsRow(int points, int pickups) {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            icon: Icons.eco,
            label: "Eco Points",
            value: points.toString(),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _statCard(
            icon: Icons.local_shipping,
            label: "Pickups",
            value: pickups.toString(),
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: primaryColor),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }

  // ⚙️ OPTIONS
  Widget _optionsCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Column(
        children: [
          _optionTile(
            icon: Icons.language,
            title: "Language",
            subtitle: "English",
            onTap: () {},
          ),
          _optionTile(
            icon: Icons.notifications,
            title: "Notifications",
            subtitle: "Enabled",
            onTap: () {},
          ),
          _optionTile(
            icon: Icons.help_outline,
            title: "Help & Support",
            subtitle: "FAQs and contact",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _optionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
