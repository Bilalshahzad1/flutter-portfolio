import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/skill_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Technical Skills",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: 620,
            child: Text(
              "Technologies and tools I use to build fast, responsive, and scalable Flutter applications.",
              style: GoogleFonts.poppins(
                color: Colors.white54,
                fontSize: 16,
                height: 1.7,
              ),
            ),
          ),


          const SizedBox(height: 50),

          Wrap(
            spacing: 30,
            runSpacing: 30,
            children: const [
              SkillCard(
                icon: Icons.flutter_dash,
                title: "Flutter",
                subtitle: "Cross-platform Apps",
              ),

              SkillCard(
                icon: Icons.code,
                title: "Dart",
                subtitle: "Programming Language",
              ),

              SkillCard(
                icon: Icons.phone_android,
                title: "Android",
                subtitle: "Deployment",
              ),

              SkillCard(
                icon: Icons.phone_iphone,
                title: "iOS",
                subtitle: "Build Configuration",
              ),

              SkillCard(
                icon: Icons.palette_outlined,
                title: "Material Design",
                subtitle: "Modern UI",
              ),

              SkillCard(
                icon: Icons.language,
                title: "Localization",
                subtitle: "English & Arabic",
              ),

              SkillCard(
                icon: Icons.storage,
                title: "SharedPreferences",
                subtitle: "Local Storage",
              ),

              SkillCard(
                icon: Icons.account_tree_outlined,
                title: "State Management",
                subtitle: "Reactive UI",
              ),
            ],
          ),
        ],
      ),
    );
  }
}


