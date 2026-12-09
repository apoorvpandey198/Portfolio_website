
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  // Apna WhatsApp number aur email yahan dalein
  final String whatsappNumber = "9598702398";
  final String receiverEmail = "apoorvpandey2019@gmail.com";

  Future<void> submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    String name = nameController.text.trim();
    String phone = phoneController.text.trim();
    String email = emailController.text.trim();
    String message = messageController.text.trim();

    String details = '''
New Contact Form Submission

Name: $name
Contact Number: $phone
Email: $email

Description:
$message
''';

    final whatsappUrl = Uri.parse(
      'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(details)}',
    );

    final emailUrl = Uri(
      scheme: 'mailto',
      path: receiverEmail,
      queryParameters: {
        'subject': 'New Contact Form Submission',
        'body': details,
      },
    );

    // Show submitted details
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Successfully Submitted!'),
        content: SingleChildScrollView(
          child: Text(details),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );

    // Open WhatsApp and email app
    try {
      await launchUrl(
        whatsappUrl,
        mode: LaunchMode.externalApplication,
      );

      await launchUrl(
        emailUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint('Unable to open contact apps: $e');
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  Widget buildField({
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          prefixIcon: Icon(icon, color: Colors.tealAccent),
          filled: true,
          fillColor: const Color(0xFF1B2935),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          errorStyle: const TextStyle(color: Colors.orangeAccent),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $hint';
          }

          if (hint == 'Email Address' &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                  .hasMatch(value.trim())) {
            return 'Enter a valid email address';
          }

          if (hint == 'Contact Number' &&
              value.trim().length < 7) {
            return 'Enter a valid contact number';
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF101820),
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 550),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'CONTACT US',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Feel free to contact us anytime!',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF182630),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.tealAccent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      buildField(
                        hint: 'Full Name',
                        controller: nameController,
                        icon: Icons.person,
                      ),

                      buildField(
                        hint: 'Contact Number',
                        controller: phoneController,
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                      ),

                      buildField(
                        hint: 'Email Address',
                        controller: emailController,
                        icon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      buildField(
                        hint: 'Describe Your Message',
                        controller: messageController,
                        icon: Icons.message,
                        maxLines: 5,
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: submitForm,
                          icon: const Icon(Icons.send),
                          label: const Text(
                            'SUBMIT NOW',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.tealAccent,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
