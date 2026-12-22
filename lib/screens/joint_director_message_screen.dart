import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class JointDirectorMessageScreen extends StatelessWidget {
  const JointDirectorMessageScreen({super.key});

  Future<void> _launchEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch email: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Message from Joint Director',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Heading above Image
              const Text(
                'MESSAGE FROM JOINT DIRECTOR',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.8,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // 2. Centered Joint Director Image Container
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: JSSColors.goldenAccent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/jointdirector.png',
                    fit: BoxFit.cover,
                    height: 220,
                    width: 220,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 220,
                        width: 220,
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
                        child: const Center(
                          child: Icon(
                            Icons.person_rounded,
                            size: 70,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Image Caption Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Dr. Basava Kumar K G',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                        letterSpacing: 0.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'JOINT DIRECTOR, TED-JSSMVP, Mysuru',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.goldenAccent,
                        letterSpacing: 0.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _launchEmail('jd-ted@jssonline.org'),
                      borderRadius: BorderRadius.circular(4),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.email_outlined,
                              size: 14,
                              color: JSSColors.primaryMaroon,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'jd-ted@jssonline.org',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: JSSColors.primaryMaroon,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Message Body Content Card (After Image & Caption)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Quote Block (Swami Vivekananda)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                        border: const Border(
                          left: BorderSide(
                            color: JSSColors.primaryMaroon,
                            width: 4,
                          ),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '“Arise, awake, and stop not until the goal is reached.”',
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '– Swami Vivekananda',
                            style: TextStyle(
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.goldenAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Paragraph 1
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 13.5,
                          color: JSSColors.textDark,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: 'J',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                'SS Academy of Technical Education, Bengaluru (JSSATEB) stands as a ',
                          ),
                          TextSpan(
                            text:
                                'center of academic distinction and technological excellence in Karnataka',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                '. Rooted in the timeless values of the JSS legacy, the institution seamlessly integrates knowledge, discipline, and ethical responsibility.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 2
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 13.5,
                          color: JSSColors.textDark,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: 'Guided by the divine vision of ',
                          ),
                          TextSpan(
                            text:
                                'His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                ', JSSATEB nurtures not merely engineers, but ',
                          ),
                          TextSpan(
                            text:
                                'responsible leaders and socially conscious innovators',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                '. Education here is a transformative journey — shaping intellect, strengthening character, and inspiring purposeful action.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 3
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 13.5,
                          color: JSSColors.textDark,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: 'With a steadfast commitment to ',
                          ),
                          TextSpan(
                            text:
                                'Proactive Research & Development (R&D) and Outcome-Based Education (OBE)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                ', the institution ensures that learning remains industry-aligned, globally competitive, and socially meaningful.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 4
                    const Text(
                      'Supported by a dedicated faculty and dynamic interdisciplinary ecosystem, students are empowered to think critically, innovate boldly, and translate ideas into impactful real-world solutions.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: JSSColors.textDark,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 5
                    const Text(
                      'At JSSATEB, excellence is not merely pursued — it is cultivated, sustained, and responsibly delivered.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.primaryMaroon,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
