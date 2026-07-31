import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/launch_helper.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 50,
        vertical: isMobile ? 40 : 0,
      ),
      child: SizedBox(
        height: isMobile ? null : MediaQuery.of(context).size.height * .88,
        child: isMobile
            ? Column(
                children: [
                  _buildText(context, true),
                  const SizedBox(height: 50),
                  _buildPhone(true),
                ],
              )
            : Row(
                children: [
                  Expanded(child: _buildText(context, false)),
                  Expanded(child: Center(child: _buildPhone(false))),
                ],
              ),
      ),
    );
  }

  Widget _buildText(BuildContext context, bool isMobile) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          "Mohammad\nShahzad Sattar",
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: isMobile ? 40 : 60,
            fontWeight: FontWeight.bold,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Flutter Developer",
          style: GoogleFonts.poppins(
            color: Colors.blueAccent,
            fontSize: isMobile ? 22 : 28,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 25),

        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? 340 : 500),
          child: Text(
            "I build beautiful cross-platform mobile applications with Flutter, focusing on performance, clean UI, and real-world business solutions.",
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: isMobile ? 16 : 18,
              height: 1.6,
            ),
          ),
        ),

        const SizedBox(height: 40),

        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            ElevatedButton(
              onPressed: () {
                openUrl("resume.pdf");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text("Download CV"),
            ),

            
          ],
        ),
      ],
    );
  }

  Widget _buildPhone(bool isMobile) {
    return MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: isMobile ? 320 : 500,
                height: isMobile ? 320 : 500,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue.withValues(alpha: .12),
                ),
              ),

              Container(
                width: isMobile ? 220 : 340,
                height: isMobile ? 450 : 690,
                decoration: BoxDecoration(
                  color: const Color(0xff20242E),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Colors.blueAccent, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(38),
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
        .moveY(begin: -8, end: 8, duration: 3.seconds, curve: Curves.easeInOut);
  }
}
