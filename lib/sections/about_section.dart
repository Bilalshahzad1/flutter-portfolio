import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final textSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About Me",
          style: GoogleFonts.poppins(
            fontSize: isMobile ? 34 : 42,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "I'm a Flutter developer who enjoys creating clean, responsive and user-friendly mobile applications. I focus on writing maintainable code and building real-world solutions that provide a great user experience.",
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: isMobile ? 16 : 18,
            height: 1.8,
          ),
        ),
      ],
    );

    final skillsSection = Column(
      children: [
        _buildTile(Icons.phone_android, "Flutter"),
        _buildTile(Icons.code, "Dart"),
        _buildTile(Icons.palette, "UI Development"),
        _buildTile(Icons.language, "Localization"),
      ],
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textSection,
                const SizedBox(height: 40),
                skillsSection,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: textSection),
                const SizedBox(width: 80),
                Expanded(child: skillsSection),
              ],
            ),
    );
  }

  Widget _buildTile(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff171C28),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 15),
          Text(
            text,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
