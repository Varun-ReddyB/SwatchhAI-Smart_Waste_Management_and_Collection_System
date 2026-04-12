import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  static const Color primaryColor = Color(0xFF6A1B9A); // Purple
  static const Color secondaryColor = Color(0xFF283593); // Indigo

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "About SwatchhAI",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // ✅ Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/dec.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // ✅ Gradient Overlay (UPDATED)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  primaryColor.withOpacity(0.9),
                  secondaryColor.withOpacity(0.6),
                ],
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeroHeader(),

                  const SizedBox(height: 20),

                  _buildSectionTitle("About App"),
                  _buildDescription(),

                  const SizedBox(height: 20),

                  _buildSectionTitle("🌍 Our Vision"),
                  _buildSection(
                    "Vision",
                    "To create a sustainable future by empowering people to manage waste smartly using AI-driven solutions.",
                    Icons.public,
                  ),

                  const SizedBox(height: 20),

                  _buildSectionTitle("🎯 Our Mission"),
                  _buildSection(
                    "Mission",
                    "• Promote correct waste segregation\n"
                        "• Simplify waste collection and tracking\n"
                        "• Encourage eco-friendly habits through rewards\n"
                        "• Educate communities on responsible waste disposal",
                    Icons.track_changes,
                  ),

                  const SizedBox(height: 30),

                  // ✅ TEAM SECTION
                  _buildSectionTitle("Meet the Team"),

                  _buildTeamMember(
                    context,
                    "Priyanshu Rai",
                    "Chief Executive Officer (CEO)",
                    "https://i.ibb.co/PZ4DSK4N/priyanshu.jpg",
                    "Visionary leader behind SwatchhAI, driving innovation and sustainability.",
                  ),

                  _buildTeamMember(
                    context,
                    "Bongaram Varun Reddy",
                    "Chief Technology Officer (CTO)",
                    "https://i.ibb.co/LDtTLR4j/varun.jpg",
                    "Leads technical strategy and AI development for scalable solutions.",
                  ),

                  _buildTeamMember(
                    context,
                    "Pathem Raghava",
                    "Chief Operating Officer (COO)",
                    "https://i.ibb.co/3mkddzPy/raghava.jpg",
                    "Ensures smooth operations and efficient execution of services.",
                  ),

                  const SizedBox(height: 40),

                  Center(
                    child: Text(
                      "🌱 Think Smart • Dispose Smart • Live Clean",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Hero Header
  Widget _buildHeroHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 30),
      child: Column(
        children: [
          Icon(Icons.recycling, size: 80, color: Colors.white),
          SizedBox(height: 15),
          Text(
            "SwatchhAI",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  offset: Offset(1, 1),
                  blurRadius: 3,
                  color: Colors.black26,
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            "AI-Powered Smart Waste Management System",
            style: TextStyle(color: Colors.white70, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ✅ Section Title
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Container(
            height: 2,
            width: 50,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  // ✅ Description
  Widget _buildDescription() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Text(
        "SwatchhAI is a smart and intelligent waste management application designed to promote proper waste segregation and sustainable living.\n\n"
        "It uses Artificial Intelligence to identify waste types such as wet, dry, hazardous, and e-waste.\n\n"
        "Features include waste scanning, pickup requests, real-time tracking, eco-rewards, and education.\n\n"
        "Our goal is to build cleaner cities and encourage responsible disposal.",
        style: TextStyle(
          fontSize: 16,
          color: Colors.white70,
          height: 1.6,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  // ✅ Section
  Widget _buildSection(String title, String content, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(fontSize: 16, color: Colors.white70),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ✅ Team Member Card
  Widget _buildTeamMember(BuildContext context, String name, String role,
      String imageUrl, String bio) {
    return GestureDetector(
      onTap: () {
        _showMemberDialog(context, name, role, imageUrl, bio);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
          ),
          title: Text(name,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(role),
          trailing: const Icon(Icons.info_outline, color: primaryColor),
        ),
      ),
    );
  }

  // ✅ Popup Dialog
  void _showMemberDialog(BuildContext context, String name, String role,
      String imageUrl, String bio) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          contentPadding: const EdgeInsets.all(16),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(imageUrl),
              ),
              const SizedBox(height: 15),
              Text(name,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text(role,
                  style: const TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 10),
              Text(
                bio,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ],
          ),
        );
      },
    );
  }
}