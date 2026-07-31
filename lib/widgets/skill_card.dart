import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SkillCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const SkillCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  State<SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<SkillCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        width: 360,
        height: 220,
        padding: const EdgeInsets.all(32),
        transform: Matrix4.translationValues(0, hovered ? -5 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: hovered ? const Color(0xFF1C2538) : const Color(0xFF171C28),
          border: Border.all(
            color: hovered ? const Color(0xFF3C4458) : const Color(0xFF2B3140),
            width: 1,
          ),
          boxShadow: hovered
              ? [
                  const BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 18,
                    offset: Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 250),
              scale: hovered ? 1.12 : 1,
              child: Icon(
                widget.icon,
                color: const Color(0xFF5B8CFF),
                size: 34,
              ),
            ),

            const Spacer(),

            Text(
              widget.title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              widget.subtitle,
              style: GoogleFonts.poppins(
                color: Colors.white54,
                fontSize: 13,
                height: 1.5,
              ),
            ),

              const Spacer(),

              Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AnimatedSlide(
                  duration: const Duration(milliseconds: 250),
                  offset: hovered ? const Offset(0.15, 0) : Offset.zero,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: hovered ? 1 : 0,
                    child: const Icon(
                      Icons.arrow_outward_rounded,
                      size: 18,
                      color: Colors.white54,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
