import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return isMobile
        ? _buildMobile(context)
        : _buildDesktop(context);
  }

  Widget _buildDesktop(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Featured Project",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: 650,
            child: Text(
              "A real-world Flutter application that showcases my ability to design, build, and deliver production-ready mobile experiences.",
              style: GoogleFonts.poppins(
                color: Colors.white54,
                fontSize: 16,
                height: 1.7,
              ),
            ),
          ),

          const SizedBox(height: 60),

          _desktopCard(),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Featured Project",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            "A real-world Flutter application that showcases my ability to design, build, and deliver production-ready mobile experiences.",
            style: GoogleFonts.poppins(
              color: Colors.white54,
              fontSize: 15,
              height: 1.7,
            ),
          ),

          const SizedBox(height: 35),

          _mobileCard(),
        ],
      ),
    );
  }

  Widget _desktopCard() {
    return Container(
      height: 550,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F2B),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFF2F3746)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sharqyah Wholesale",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    "A complete wholesale shopping application built with Flutter featuring bilingual support, warehouse inventory management, employee login, favorites, and optimized product search.",
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 16,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TechChip(label: "Flutter"),
                      TechChip(label: "Dart"),
                      TechChip(label: "Localization"),
                      TechChip(label: "Material Design"),
                      TechChip(label: "Shared Preferences"),
                    ],
                  ),

                  const SizedBox(height: 36),

                  Text(
                    "Key Features",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Column(
                    children: [
                      FeatureItem(text: "Smart Product Search"),
                      SizedBox(height: 16),
                      FeatureItem(text: "Employee Login"),
                      SizedBox(height: 16),
                      FeatureItem(text: "English & Arabic"),
                      SizedBox(height: 16),
                      FeatureItem(text: "Favorites"),
                      SizedBox(height: 16),
                      FeatureItem(text: "Warehouse Inventory"),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Center(
              child: _phonePreview(false),
            ),
          ),
        ],
      ),
    );
  }
  Widget _mobileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F2B),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFF2F3746)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Sharqyah Wholesale",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            "A complete wholesale shopping application built with Flutter featuring bilingual support, warehouse inventory management, employee login, favorites, and optimized product search.",
            style: GoogleFonts.poppins(
              color: Colors.white60,
              fontSize: 15,
              height: 1.8,
            ),
          ),

          const SizedBox(height: 24),

          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              TechChip(label: "Flutter"),
              TechChip(label: "Dart"),
              TechChip(label: "Localization"),
              TechChip(label: "Material Design"),
              TechChip(label: "Shared Preferences"),
            ],
          ),

          const SizedBox(height: 30),

          Text(
            "Key Features",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 18),

          const FeatureItem(text: "Smart Product Search"),
          SizedBox(height: 12),
          const FeatureItem(text: "Employee Login"),
          SizedBox(height: 12),
          const FeatureItem(text: "English & Arabic"),
          SizedBox(height: 12),
          const FeatureItem(text: "Favorites"),
          SizedBox(height: 12),
          const FeatureItem(text: "Warehouse Inventory"),

          const SizedBox(height: 40),

          Center(child: _phonePreview(true)),
        ],
      ),
    );
  }

  Widget _phonePreview(bool isMobile) {
    return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: isMobile ? 260 : 320,
                height: isMobile ? 260 : 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue.withValues(alpha: .08),
                ),
              ),

              Container(
                width: isMobile ? 180 : 230,
                height: isMobile ? 370 : 480,
                decoration: BoxDecoration(
                  color: const Color(0xff20242E),
                  borderRadius: BorderRadius.circular(isMobile ? 28 : 32),
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 30,
                      offset: Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(isMobile ? 26 : 30),
                  child: Image.asset(
                    "assets/images/wholesale.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(begin: -6, end: 6, duration: 3.seconds, curve: Curves.easeInOut);
  }
}

class TechChip extends StatelessWidget {
  final String label;

  const TechChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF222836),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: const Color(0xFF31384A)),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: Colors.white60,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}


class FeatureItem extends StatelessWidget {
  final String text;

  const FeatureItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          size: 18,
          color: Color(0xFF5B8CFF),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,
            style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
