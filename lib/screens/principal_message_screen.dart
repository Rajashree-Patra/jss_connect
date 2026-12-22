import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class PrincipalMessageScreen extends StatelessWidget {
  const PrincipalMessageScreen({super.key});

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

  Future<void> _launchPhone(String phone) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(RegExp(r'[^0-9+]'), ''),
    );
    try {
      await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch phone: $e');
    }
  }

  Future<void> _openProfilePdf(BuildContext context) async {
    const fileName = 'Dr. P Mallu-JSSATEB-PRINCIPAL.pdf';
    const label = 'Dr. P Mallu Profile';
    try {
      final byteData = await rootBundle.load('assets/pdf/$fileName');
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(
        byteData.buffer.asUint8List(
            byteData.offsetInBytes, byteData.lengthInBytes),
      );

      final result = await OpenFilex.open(tempFile.path);
      if (result.type != ResultType.done && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PdfViewerPage(
              title: label,
              pdfUrl: 'assets/pdf/$fileName',
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint('PDF OPEN ERROR: $e');
      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PdfViewerPage(
              title: label,
              pdfUrl: 'assets/pdf/$fileName',
            ),
          ),
        );
      }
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
          'Message from Principal',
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
              // 1. Heading Above Image
              const Text(
                'MESSAGE FROM PRINCIPAL',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.8,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // 2. Centered Principal Image Container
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
                    'assets/images/PRINCIPAL.jpg',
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
                            Icons.school_rounded,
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
                      'Dr. P MALLU',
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
                      'PRINCIPAL',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.goldenAccent,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),

                    // Email 1
                    InkWell(
                      onTap: () => _launchEmail('principal@jssateb.ac.in'),
                      borderRadius: BorderRadius.circular(4),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.email_outlined,
                                size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 6),
                            Text(
                              'principal@jssateb.ac.in',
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
                    const SizedBox(height: 4),

                    // Email 2
                    InkWell(
                      onTap: () => _launchEmail('principal.jssateb97@gmail.com'),
                      borderRadius: BorderRadius.circular(4),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.email_outlined,
                                size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 6),
                            Text(
                              'principal.jssateb97@gmail.com',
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
                    const SizedBox(height: 10),

                    // Profile PDF Link
                    InkWell(
                      onTap: () => _openProfilePdf(context),
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: JSSColors.goldenAccent,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(
                              Icons.picture_as_pdf_rounded,
                              size: 16,
                              color: JSSColors.primaryMaroon,
                            ),
                            SizedBox(width: 6),
                            Text(
                              '(CLICK HERE TO VIEW PROFILE)',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: JSSColors.primaryMaroon,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Phone numbers
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.phone_outlined,
                            size: 14, color: JSSColors.primaryMaroon),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: () => _launchPhone('080-28611902'),
                          child: const Text(
                            '080-28611902',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.primaryMaroon,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        const Text(
                          '  |  ',
                          style: TextStyle(
                              color: JSSColors.goldenAccent,
                              fontWeight: FontWeight.bold),
                        ),
                        InkWell(
                          onTap: () => _launchPhone('080-26760798'),
                          child: const Text(
                            '080-26760798 (R)',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.primaryMaroon,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Message Body Card Container (Below Image)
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
                    // Quote Block (Rabindranath Tagore)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                        border: const Border(
                          left: BorderSide(
                            color: JSSColors.goldenAccent,
                            width: 4,
                          ),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '“The highest education is that which does not merely give us information but makes our life in harmony with all existence.”',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                              height: 1.45,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            '— Rabindranath Tagore',
                            style: TextStyle(
                              fontSize: 12.5,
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
                            text: 'It is my privilege and pleasure to welcome you to ',
                          ),
                          TextSpan(
                            text:
                                'JSS Academy of Technical Education, Bengaluru (JSSATEB)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                ', an institution committed to academic excellence, technological advancement, innovation, and value-based education.',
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
                            text:
                                'At JSSATEB, we believe that higher education must go beyond the transmission of knowledge. It should create an environment ',
                          ),
                          TextSpan(
                            text:
                                'where ideas are explored, knowledge is created, innovation is encouraged, and students evolve into competent professionals, responsible leaders, and enlightened citizens',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                '. The true strength of an institution lies in the relevance and impact it creates for industry, society, and the nation.',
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
                            text: 'Built on the distinguished legacy of ',
                          ),
                          TextSpan(
                            text: 'JSS Mahavidyapeetha',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text: ' and guided by the vision and blessings of ',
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
                            text: ', JSSATEB continues to uphold ',
                          ),
                          TextSpan(
                            text:
                                'quality, excellence, ethics, and social responsibility',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' as the foundations of its academic journey.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 4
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
                            text:
                                'In a rapidly changing world driven by emerging technologies, artificial intelligence, sustainability challenges, and evolving industry expectations, our academic ecosystem is strengthened through ',
                          ),
                          TextSpan(
                            text:
                                'Outcome-Based Education, experiential learning, interdisciplinary engagement, research, innovation, entrepreneurship, and industry collaboration',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20), // Green highlight from screenshot
                            ),
                          ),
                          TextSpan(
                            text:
                                '. We encourage students to think critically, learn continuously, and translate knowledge into meaningful real-world solutions.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 5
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
                            text:
                                'Holistic development is equally important at JSSATEB. Students are encouraged to participate in technical clubs, professional society chapters, project exhibitions, hackathons, NSS activities, sports, and cultural programmes. Platforms such as ',
                          ),
                          TextSpan(
                            text: 'Tachyon Motorsport',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text: ' and chapters of ',
                          ),
                          TextSpan(
                            text:
                                'CSI, IEEE, IIF, SAE, ACC, and other professional bodies',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' nurture leadership, teamwork, creativity, and professional confidence.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 6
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
                            text: 'We place strong emphasis on ',
                          ),
                          TextSpan(
                            text:
                                'proactive Research & Development, start-ups, intellectual property creation, technology development, and multidisciplinary collaboration',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE65100), // Orange highlight from screenshot
                            ),
                          ),
                          TextSpan(
                            text: '. Our strong industry–institute interface, supported by ',
                          ),
                          TextSpan(
                            text: 'more than 50 MoUs with reputed organizations',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE65100),
                            ),
                          ),
                          TextSpan(
                            text:
                                ', enables industrial visits, internships, industry projects, consultancy, expert interactions, training, and curriculum enrichment.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 7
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
                            text: 'As we move forward, our aspiration is to position ',
                          ),
                          TextSpan(
                            text:
                                'JSSATEB as a distinguished institution known for academic excellence, research and innovation, entrepreneurship, industry engagement, and societal impact',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          TextSpan(
                            text: '.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Paragraph 8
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
                            text: 'At JSSATEB, excellence is ',
                          ),
                          TextSpan(
                            text:
                                'a continuous journey of learning, creating, innovating, and contributing responsibly to the future',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20), // Green highlight from screenshot
                            ),
                          ),
                          TextSpan(
                            text: '.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Sign-off Box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dr. P. Mallu',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Principal',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.textMuted,
                            ),
                          ),
                        ],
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
