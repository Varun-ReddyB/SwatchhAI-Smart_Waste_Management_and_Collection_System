import 'package:flutter/material.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  // 🎨 SwachhAI Theme Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF283593);
  static const Color accentColor = Color(0xFFE1BEE7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Waste Segregation Guide"),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _introCard(),
            const SizedBox(height: 20),
            _wasteTypeCard(
              title: "Wet Waste (Green Bin)",
              icon: Icons.eco,
              color: Colors.green,
              examples: "Food scraps, vegetable peels, leftovers",
              tips:
                  "Convert wet waste into compost. Do not mix with plastics.",
            ),
            _wasteTypeCard(
              title: "Dry Waste (Blue Bin)",
              icon: Icons.recycling,
              color: Colors.blue,
              examples: "Plastic, paper, glass, metal",
              tips:
                  "Clean and dry items before disposal for better recycling.",
            ),
            _wasteTypeCard(
              title: "Hazardous / E-Waste (Red Bin)",
              icon: Icons.warning,
              color: Colors.red,
              examples:
                  "Batteries, bulbs, electronics, medical waste",
              tips:
                  "Dispose only at authorized collection centers.",
            ),
            const SizedBox(height: 20),
            _dosAndDontsCard(),
            const SizedBox(height: 20),
            _impactCard(),
          ],
        ),
      ),
    );
  }

  // 📘 INTRO CARD
  Widget _introCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Icon(Icons.school, size: 48, color: primaryColor),
            SizedBox(height: 10),
            Text(
              "Learn Smart Waste Management",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Proper waste segregation helps reduce pollution, "
              "improves recycling efficiency, and creates a cleaner city.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ♻️ WASTE TYPE CARD
  Widget _wasteTypeCard({
    required String title,
    required IconData icon,
    required Color color,
    required String examples,
    required String tips,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text("Examples: $examples"),
                  const SizedBox(height: 6),
                  Text(
                    "Tip: $tips",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ DOs & ❌ DON'Ts
  Widget _dosAndDontsCard() {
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
              "Do’s and Don’ts",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Segregate waste at source"),
            ),
            ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Use correct bin colors"),
            ),
            ListTile(
              leading: Icon(Icons.cancel, color: Colors.red),
              title: Text("Do not mix wet and dry waste"),
            ),
            ListTile(
              leading: Icon(Icons.cancel, color: Colors.red),
              title: Text("Do not dump hazardous waste in regular bins"),
            ),
          ],
        ),
      ),
    );
  }

  // 🌍 ENVIRONMENTAL IMPACT
  Widget _impactCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Icon(Icons.public, size: 48, color: primaryColor),
            SizedBox(height: 10),
            Text(
              "Why It Matters",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Correct waste segregation reduces landfill waste, "
              "prevents soil and water pollution, and supports a "
              "sustainable environment for future generations.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
