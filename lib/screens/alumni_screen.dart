import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class AlumniScreen extends StatelessWidget {
  const AlumniScreen({super.key});

  // Replace with your actual JSSATEB Alumni Association URL
  final String _alumniPortalUrl = 'https://jssatebalumni.com/';

  Future<void> _launchAlumniWebsite(BuildContext context) async {
    final Uri url = Uri.parse(_alumniPortalUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the Alumni website')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Summarized objective points matching your screenshot
    final List<String> objectives = [
      'Foster stronger engagement between the institute, alumni, and current students.',
      'Modernize campus facilities and support internships, industrial training, and placements.',
      'Organize value-added sessions including personality development, guest lectures, and seminars.',
      'Provide scholarships, loans, and financial assistance to deserving students for higher studies.',
      'Extend technical consultancy and testing services to industries connected with alumni.',
      'Promote educational, cultural, and sports activities across the community.',
      'Publish journals, newsletters, and professional literature for alumni members.',
      'Collaborate with faculty and students on curriculum design and sponsored research.',
      'Support local communities through Corporate Social Responsibility (CSR) initiatives.',
      'Encourage and mentor alumni in achieving their professional milestones.',
      'Partner with the institution to build a dedicated Centre of Excellence.',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Alumni',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Header Icon matching AriiaScreen
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                      ),
                    ),
                    child: const Icon(
                      Icons.groups_rounded,
                      color: JSSColors.primaryMaroon,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Title matching AriiaScreen header style
                  const Text(
                    'ALUMNI',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      height: 1.35,
                      letterSpacing: 0.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),

                  // Welcome Subtitle
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Welcome to Our Esteemed Alumni Community',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.textDark,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Body Paragraph matching AriiaScreen body text style
                  const Text(
                    'JSS Academy of Technical Education, Bengaluru (JSSATEB) has cultivated a global community of engineers, entrepreneurs, researchers, and leaders. Since the first batch graduated in 2001, more than 8,000 alumni have gone on to serve organizations worldwide as ambassadors of excellence and innovation.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 20),

                  // Objectives Heading
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Objectives:',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.primaryMaroon,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Objectives Bullet List
                  ...objectives.map((item) => _buildObjectiveItem(item)),

                  const SizedBox(height: 16),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),

                  // Website Link Section
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      const Text(
                        'To Visit JSSATEB Alumni Association Website',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      ElevatedButton(
                        onPressed: () => _launchAlumniWebsite(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: JSSColors.goldenAccent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14),
                              bottomRight: Radius.circular(14),
                              topRight: Radius.circular(4),
                              bottomLeft: Radius.circular(4),
                            ),
                          ),
                        ),
                        child: const Text(
                          'Click here',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildObjectiveItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 7, right: 10),
            child: Icon(
              Icons.circle,
              size: 6,
              color: JSSColors.primaryMaroon,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: JSSColors.textDark,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}