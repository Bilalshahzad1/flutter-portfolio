import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/responsive.dart';
import '../utils/launch_helper.dart';

class Navbar extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onAbout;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  const Navbar({
    super.key,
    required this.onHome,
    required this.onAbout,
    required this.onProjects,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isMobile(context)) {
      return _buildMobileNavbar(context);
    }

    return _buildDesktopNavbar(context);
  }

  Widget _buildDesktopNavbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
      child: Row(
        children: [
          GestureDetector(
            onTap: onHome,
            child: Text(
              "Mohammad.",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Spacer(),

          TextButton(onPressed: onAbout, child: const Text("About")),
          TextButton(onPressed: onProjects, child: const Text("Projects")),
          TextButton(onPressed: onContact, child: const Text("Contact")),

          const SizedBox(width: 25),

          ElevatedButton(
            onPressed: () {
              openUrl("resume.pdf");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
            child: const Text("Resume"),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNavbar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          GestureDetector(
            onTap: onHome,
            child: Text(
              "Mohammad.",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Spacer(),

          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: Colors.white),
            color: const Color(0xFF1B2233),
            onSelected: (value) {
              switch (value) {
                case 'about':
                  onAbout();
                  break;
                case 'projects':
                  onProjects();
                  break;
                case 'contact':
                  onContact();
                  break;
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'about', child: Text('About')),
              PopupMenuItem(value: 'projects', child: Text('Projects')),
              PopupMenuItem(value: 'contact', child: Text('Contact')),
            ],
          ),
        ],
      ),
    );
  }
}
