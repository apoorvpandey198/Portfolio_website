import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const Color backgroundColor = Color(0xFF17212B);
  static const Color cardColor = Color(0xFF202D3A);
  static const Color accentColor = Color(0xFF00D9FF);

  final List<Map<String, dynamic>> projects = const [
    {
      'name': 'E-Commerce App',
      'headline': 'Modern Online Shopping Experience',
      'technologies': ['Flutter', 'Dart', 'Firebase'],
      'description':
          'A modern e-commerce application where users can explore products, add items to cart, manage orders and enjoy a smooth shopping experience.',
      'github':
          'https://github.com/apoorvpandey198/E-Commerce-Mobile-Application.git',
    },
    {
      'name': 'Weather App',
      'headline': 'Real-Time Weather Forecast Application',
      'technologies': ['Flutter', 'Dart', 'REST API'],
      'description':
          'A weather application that provides real-time weather updates, temperature, humidity and weather forecasts for different locations.',
      'github':
          'https://github.com/apoorvpandey198/7-Days-Wheather-Forcast.git',
    },
    {
      'name': 'Portfolio Website',
      'headline': 'Personal Developer Portfolio',
      'technologies': ['Flutter', 'Dart', 'Responsive UI'],
      'description':
          'A personal portfolio project showcasing developer skills, projects, achievements and contact information with a clean and responsive design.',
      'github': 'https://github.com/apoorvpandey198/Portfolio_website.git',
    },
  ];

  Future<void> openGithub(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 60,
      ),
      child: Column(
        children: [
          const Text(
            'MY PROJECTS',
            style: TextStyle(
              color: accentColor,
              fontSize: 16,
              letterSpacing: 4,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Featured Work',
            style: TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Some of my recent projects and development work.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 45),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 900 ? 3 : 1;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: projects.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 22,
                  mainAxisSpacing: 22,
                  mainAxisExtent: 340,
                ),
                itemBuilder: (context, index) {
                  final project = projects[index];

                  return Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: accentColor.withOpacity(0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: accentColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.code,
                            color: accentColor,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          project['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project['headline'],
                          style: const TextStyle(
                            color: accentColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          project['description'],
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 7,
                          runSpacing: 7,
                          children: [
                            for (final tech in project['technologies'])
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: accentColor.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  tech,
                                  style: const TextStyle(
                                    color: accentColor,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              openGithub(project['github']);
                            },
                            icon: const Icon(
                              Icons.open_in_new,
                              size: 17,
                            ),
                            label: const Text('View on GitHub'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              foregroundColor: backgroundColor,
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
