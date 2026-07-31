import 'package:flutter/material.dart';
import '../sections/about_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/navbar.dart';
import '../sections/skills_section.dart';
import '../sections/project_section.dart';
import '../sections/contact_section.dart';
import '../widgets/footer.dart';

final ScrollController scrollController = ScrollController();

final aboutKey = GlobalKey();
final skillsKey = GlobalKey();
final projectKey = GlobalKey();
final contactKey = GlobalKey();
final heroKey = GlobalKey();

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      body: Column(
        children: [
          Navbar(
            onHome: () => Scrollable.ensureVisible(
              heroKey.currentContext!,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            ),

            onAbout: () => Scrollable.ensureVisible(
              aboutKey.currentContext!,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            ),

            onProjects: () => Scrollable.ensureVisible(
              projectKey.currentContext!,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            ),

            onContact: () => Scrollable.ensureVisible(
              contactKey.currentContext!,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  KeyedSubtree(key: heroKey, child: const HeroSection()),
                  KeyedSubtree(key: aboutKey, child: const AboutSection()),
                  KeyedSubtree(key: skillsKey, child: const SkillsSection()),
                  KeyedSubtree(key: projectKey, child: const ProjectSection()),
                  KeyedSubtree(key: contactKey, child: const ContactSection()),
                  const Footer(),
                ]
              ),
            ),
          ),
        ],
      ),
    );
  }
}
