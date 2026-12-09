
import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF101820),
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 50,
      ),
      child: Column(
        children: [
          const Text(
            'MY SKILLS',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            height: 3,
            width: 80,
            color: Colors.cyanAccent,
          ),

          const SizedBox(height: 40),

          // FLUTTER DEVELOPMENT
          const Text(
            'Flutter Development',
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Wrap(
            spacing: 15,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: [
              skillItem(
                context,
                'Dart',
                Icons.code,
                'Dart programming, variables, functions, loops, OOP and asynchronous programming.',
              ),

              skillItem(
                context,
                'Flutter UI',
                Icons.phone_android,
                'Creating attractive user interfaces using widgets, Container, Row, Column, Stack and layouts.',
              ),

              skillItem(
                context,
                'Navigation',
                Icons.navigation,
                'Screen navigation using Navigator, routes and passing data between screens.',
              ),

              skillItem(
                context,
                'API Integration',
                Icons.api,
                'REST API integration, HTTP requests, JSON parsing and fetching dynamic data.',
              ),

              skillItem(
                context,
                'Firebase',
                Icons.cloud,
                'Firebase Authentication, Cloud Firestore and cloud database integration.',
              ),

              skillItem(
                context,
                'SQLite Database',
                Icons.storage,
                'Local database management, creating tables, inserting, updating, deleting and fetching records.',
              ),

              skillItem(
                context,
                'SharedPreferences',
                Icons.save,
                'Storing small local data such as login status, user preferences and application settings.',
              ),

              skillItem(
                context,
                'CRUD Operations',
                Icons.dataset,
                'Create, Read, Update and Delete operations for managing application data.',
              ),

              skillItem(
                context,
                'State Management',
                Icons.settings,
                'Managing application state and updating UI dynamically.',
              ),
            ],
          ),

          const SizedBox(height: 50),

          // DATA SCIENCE
          const Text(
            'Data Science',
            style: TextStyle(
              color: Colors.orangeAccent,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Wrap(
            spacing: 15,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: [
              skillItem(
                context,
                'Python',
                Icons.code,
                'Python basics, variables, loops, functions, OOP and data handling.',
              ),

              skillItem(
                context,
                'NumPy',
                Icons.calculate,
                'Numerical computing, arrays, matrices and mathematical operations.',
              ),

              skillItem(
                context,
                'Pandas',
                Icons.table_chart,
                'Data cleaning, data manipulation, DataFrames and data analysis.',
              ),

              skillItem(
                context,
                'Matplotlib',
                Icons.bar_chart,
                'Creating charts, graphs and data visualizations.',
              ),

              skillItem(
                context,
                'Machine Learning',
                Icons.psychology,
                'Introduction to supervised learning, unsupervised learning and model training.',
              ),

              skillItem(
                context,
                'Data Analysis',
                Icons.analytics,
                'Exploratory data analysis, finding patterns and interpreting datasets.',
              ),

              skillItem(
                context,
                'SQL',
                Icons.storage,
                'Database management, SELECT, INSERT, UPDATE, DELETE, JOIN, GROUP BY and aggregate functions.',
              ),

              skillItem(
                context,
                'MS Excel',
                Icons.table_chart,
                'Excel formulas, functions, VLOOKUP, XLOOKUP, Pivot Tables, charts and data cleaning.',
              ),
            ],
          ),

          const SizedBox(height: 35),

          const Text(
            'Click on any skill to explore what I have learned.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // SKILL CARD
  Widget skillItem(
      BuildContext context,
      String title,
      IconData icon,
      String description,
      ) {
    return _SkillCard(
      title: title,
      icon: icon,
      onTap: () {
        showDialog(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              backgroundColor: const Color(0xFF253545),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  Icon(
                    icon,
                    color: Colors.cyanAccent,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              content: Text(
                description,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.7,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      color: Colors.cyanAccent,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// HOVER ANIMATION SKILL CARD

class _SkillCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _SkillCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: 155,
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 20,
          ),
          decoration: BoxDecoration(
            color: isHovered
                ? const Color(0xFF007F95)
                : const Color(0xFF253545),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.cyanAccent,
              width: isHovered ? 2 : 1,
            ),
            boxShadow: isHovered
                ? [
              BoxShadow(
                color: Colors.cyanAccent.withOpacity(0.35),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ]
                : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                color: Colors.white,
                size: 35,
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
