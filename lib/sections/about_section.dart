import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      color: const Color(0xFF17212B),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'ABOUT ME',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'I am an MCA graduate with 1.5 years of professional experience in software development, specializing in Flutter application development. '
            'I have hands-on experience with Flutter, Dart, Firebase, REST API integration, and state management. '
            'I am passionate about building scalable, responsive, and user-friendly applications. '
            'I believe in continuous learning, problem-solving, and delivering quality software solutions.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 35),
          const Text(
            'EDUCATION',
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          educationCard(
            'Master of Computer Applications (MCA)',
            ' Dr. Rammanohar Lohia Avadh University',
            'Completed',
            Icons.school,
          ),
          const SizedBox(height: 15),
          educationCard(
            'B.Sc. (Hons.) Computer Science',
            'Teerthanker Mahaveer University ',
            'Completed',
            Icons.computer,
          ),
        ],
      ),
    );
  }

  static Widget educationCard(
    String degree,
    String college,
    String status,
    IconData icon,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF253545),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.cyanAccent.withOpacity(0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.cyanAccent,
            size: 35,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  degree,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  college,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  status,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
