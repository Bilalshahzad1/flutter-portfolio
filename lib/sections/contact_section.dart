import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/launch_helper.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 60 : 120,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isMobile ? 30 : 70),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F2B),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFF2F3746)),
        ),
        child: Column(
          children: [
            Text(
              "Let's Build Something Great",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: isMobile ? double.infinity : 700,
              child: Text(
                "Whether you're looking for a Flutter developer, have a project in mind, or simply want to connect, I'd love to hear from you.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white54,
                  fontSize: 17,
                  height: 1.8,
                ),
              ),
            ),

            const SizedBox(height: 55),

            isMobile
                ? Column(
                    children: [
                      ContactCard(
                        icon: Icons.email_outlined,
                        title: "Email",
                        subtitle: "bilalsilat0@gmail.com",
                        onTap: () {
                          openUrl("mailto:bilalsilat0@gmail.com");
                        },
                      ),

                      SizedBox(height: 20),

                      ContactCard(
                        icon: Icons.chat,
                        title: "WhatsApp",
                        subtitle: "+966 57 117 8406",
                        onTap: () {
                          openUrl("https://wa.me/966571178406");
                        },
                      ),

                      SizedBox(height: 20),

                      ContactCard(
                        icon: Icons.phone,
                        title: "Call / SMS",
                        subtitle: "+966 57 117 8406",
                        onTap: () {
                          openUrl("tel:+966571178406");
                        },
                      ),

                      SizedBox(height: 20),

                      ContactCard(
                        icon: Icons.code,
                        title: "GitHub",
                        subtitle: "github.com/Bilalshahzad1",
                        onTap: () {
                          openUrl("https://github.com/Bilalshahzad1");
                        },
                      ),

                      SizedBox(height: 20),

                      ContactCard(
                        icon: Icons.work_outline,
                        title: "LinkedIn",
                        subtitle: "linkedin.com/in/extreme-learner-804596271",
                        onTap: () {
                          openUrl(
                            "https://www.linkedin.com/in/extreme-learner-804596271/",
                          );
                        },
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ContactCard(
                        icon: Icons.email_outlined,
                        title: "Email",
                        subtitle: "bilalsilat0@gmail.com",
                        onTap: () {
                          openUrl("mailto:bilalsilat0@gmail.com");
                        },
                      ),

                      SizedBox(width: 25),

                      ContactCard(
                        icon: Icons.chat,
                        title: "WhatsApp",
                        subtitle: "+966 57 117 8406",
                        onTap: () {
                          openUrl("https://wa.me/966571178406");
                        },
                      ),

                      SizedBox(width: 25),

                      ContactCard(
                        icon: Icons.phone,
                        title: "Call / SMS",
                        subtitle: "+966 57 117 8406",
                        onTap: () {
                          openUrl("tel:+966571178406");
                        },
                      ),

                      SizedBox(width: 25),

                      ContactCard(
                        icon: Icons.code,
                        title: "GitHub",
                        subtitle: "github.com/Bilalshahzad1",
                        onTap: () {
                          openUrl("https://github.com/Bilalshahzad1");
                        },
                      ),

                      SizedBox(width: 25),

                      ContactCard(
                        icon: Icons.work_outline,
                        title: "LinkedIn",
                        subtitle: "linkedin.com/in/extreme-learner-804596271",
                        onTap: () {
                          openUrl(
                            "https://www.linkedin.com/in/extreme-learner-804596271/",
                          );
                        },
                      ),
                    ],
                  ),
           
          ],
        ),
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
  borderRadius: BorderRadius.circular(22),
  onTap: onTap,
  child: Container(
      constraints: const BoxConstraints(minWidth: 260),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF222836),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFF31384A)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF5B8CFF), size: 34),

          const SizedBox(height: 20),

          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: Colors.white54, fontSize: 14),
          ),
        ],
      ),
  ),
    );
  }
}
