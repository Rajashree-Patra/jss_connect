import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class DeanResearchScreen extends StatelessWidget {
  const DeanResearchScreen({super.key});

  Future<void> _launchEmail(String email) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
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

  void _openPdf(BuildContext context, String title, String pdfUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: title,
          pdfUrl: pdfUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> departments = [
      'Civil Engineering',
      'Computer Science and Engineering',
      'Electronics and Communication Engineering',
      'Electronics and Instrumentation Engineering',
      'Information Science and Engineering',
      'Mechanical Engineering',
      'Master of Business Administration',
      'M.Tech in VLSI Design & Embedded Systems',
      'Physics Department',
      'Chemistry Department',
      'Mathematics Department',
    ];

    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Dean Research',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Main Page Heading
              const Center(
                child: Text(
                  'DEAN RESEARCH',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),

              // Officer Profile Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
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
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: JSSColors.goldenAccent, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/Dr.Mahesh-B.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Center(
                          child: Icon(
                            Icons.biotech_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 64,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Dr. B Mahesh',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'B.Sc, M.Sc, Ph.D',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.goldenAccent,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Dean Research, Professor\nDept. of Chemistry, JSSATEB',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: JSSColors.textMuted,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    const SizedBox(height: 8),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        InkWell(
                          onTap: () => _launchEmail('dean_research@jssateb.ac.in'),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                              SizedBox(width: 4),
                              Text(
                                'dean_research@jssateb.ac.in',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: JSSColors.primaryMaroon,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => _launchPhone('080-28612565'),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                              SizedBox(width: 4),
                              Text(
                                '080-28612565',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: JSSColors.textDark,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Message Section Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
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
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.forum_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Message from Dean Research',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 14),
                    Text(
                      'JSS Academy of Technical Education facilitates and encourages a research culture among all the faculty and students. Our primary role is to connect with the external world and promote research through high-quality publications, project funding, and consulting services. JSSATE motivates faculty and students to converge and share ideas and experiences. Additionally, all the branches can focus on improving research integrity and culture to contribute to the most suitable practices and their impact. Our HODs and faculties are at the advent of fostering a favorable research eco-system by participating in training and stimulating conversations to address challenging questions openly and sincerely. Thus, initiating impactful modes to establish a research culture and to enhance morale in the institution to accentuate the importance of research-based education and engage all faculties and stakeholders.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'The institute encourages the participation and arrangement of international and national conferences, seminars, workshops, panel discussions, and faculty development programs. Departments are striving to excel in various thrust domains in research by publishing the findings in high-impact journals. Career progression is a pivotal character in retention and enriches not just the quality of research for the JSSATE but society at large. Researchers experience more appreciation in terms of improvement in skill, enhanced quality of research-based teaching, and the highest ethical standards for the students of JSSATEB. They are actively involved in authoring research papers, books, book chapters, proposals, consultancy and the filing of patents. Faculties have MOUs with industries, and institutions of national significance to facilitate exchanges and other corroborative research activities. Thus, JSSATEB facilitates open deliberations that can help prompt a more collaborative atmosphere by allowing our researchers to disseminate their ventures-not only their conquests but also their "failures!" It contributes to the researchers\' high opinion and trust by allowing open conversation and providing aid when something does not always go as planned.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Recognized VTU Research Centers Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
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
                    const Row(
                      children: [
                        Icon(
                          Icons.science_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'VTU Recognized Research Departments',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...departments.map((dept) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_circle_rounded,
                                color: JSSColors.primaryMaroon,
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                dept,
                                style: const TextStyle(
                                  color: JSSColors.textDark,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Roles and Responsibilities Document Link Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Official Document & Guidelines',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: JSSColors.primaryMaroon,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        _openPdf(
                          context,
                          'ROLES AND RESPONSIBILITIES of DEAN_RESEARCH',
                          'assets/pdf/ROLES-AND-RESPONSIBILITIES-of-DEAN_RESEARCH.pdf',
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: JSSColors.primaryMaroon,
                        foregroundColor: Colors.white,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(
                        Icons.picture_as_pdf_rounded,
                        size: 18,
                        color: JSSColors.goldenAccent,
                      ),
                      label: const Text(
                        'Click Here : ROLES AND RESPONSIBILITIES of DEAN_RESEARCH',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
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
    ),
    );
  }
}
