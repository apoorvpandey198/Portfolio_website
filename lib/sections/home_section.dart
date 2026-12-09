import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  static const Color backgroundColor = Color(0xFF101820);
  static const Color accentColor = Color(0xFF00D9FF);

  final String githubUrl = 'https://github.com/apoorvpandey198';

  final String linkedinUrl = 'https://www.linkedin.com/in/apoorvpandey198';

  // Local Profile Image
  final String profileImage = 'assets/images/apoorvpandey.png';

  Future<void> openSocialLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 500),
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 50,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 700;

          return Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // PROFILE IMAGE

              Container(
                width: isMobile ? 220 : 300,
                height: isMobile ? 220 : 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor,
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withOpacity(0.25),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    profileImage,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 100,
                      );
                    },
                  ),
                ),
              ),

              SizedBox(
                width: isMobile ? 0 : 65,
                height: isMobile ? 35 : 0,
              ),

              // DEVELOPER INTRODUCTION

              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: isMobile
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'HELLO, I AM',
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 16,
                        letterSpacing: 4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Flutter Developer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'I am a passionate Flutter Developer '
                      'who loves building beautiful, responsive '
                      'and user-friendly mobile and web applications. '
                      'I enjoy learning new technologies and '
                      'turning creative ideas into real-world projects.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.8,
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Connect With Me',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // SOCIAL MEDIA ICONS

                    Row(
                      mainAxisAlignment: isMobile
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.start,
                      children: [
                        // GITHUB

                        InkWell(
                          onTap: () {
                            openSocialLink(githubUrl);
                          },
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF202D3A),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: accentColor,
                              ),
                            ),
                            child: const Icon(
                              Icons.code,
                              color: accentColor,
                              size: 28,
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),

                        // LINKEDIN

                        InkWell(
                          onTap: () {
                            openSocialLink(linkedinUrl);
                          },
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF202D3A),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: accentColor,
                              ),
                            ),
                            child: const Icon(
                              Icons.business_center,
                              color: accentColor,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
