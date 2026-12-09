
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'sections/home_section.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/projects_section.dart';
import 'sections/contact_section.dart';
import 'widgets/navbar.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController controller = ScrollController();

  final List<GlobalKey> sectionKeys = List.generate(
    5,
        (_) => GlobalKey(),
  );

  void navigate(int index) {
    if (index < 0 || index >= sectionKeys.length) return;

    final sectionContext = sectionKeys[index].currentContext;

    if (sectionContext != null) {
      Scrollable.ensureVisible(
        sectionContext,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
        alignment: 0,
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Navbar(onNavigate: navigate),

          Expanded(
            child: SingleChildScrollView(
              controller: controller,
              child: Column(
                children: [
                  HomeSection(key: sectionKeys[0]),
                  AboutSection(key: sectionKeys[1]),
                  SkillsSection(key: sectionKeys[2]),
                  ProjectsSection(key: sectionKeys[3]),
                  ContactSection(key: sectionKeys[4]),

                  const SizedBox(height: 30),

                  Text(
                    '© 2026 My Portfolio | Made with Flutter',
                    style: GoogleFonts.poppins(
                      color: Colors.white54,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
