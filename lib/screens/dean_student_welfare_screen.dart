import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class DeanStudentWelfareScreen extends StatelessWidget {
  const DeanStudentWelfareScreen({super.key});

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
    final List<String> responsibilities = [
      'Ensuring discipline and maintaining decorum among students across the campus.',
      'Acting as the primary point of contact between the institution and parents/guardians regarding students’ progress and concerns.',
      'Ensuring a ragging-free, safe, and inclusive campus environment.',
      'Planning and organizing extracurricular and co-curricular activities.',
      'Facilitating student counselling, mentoring, and related developmental programs.',
      'Coordinating Merit-cum-Means scholarships and other scholarship schemes.',
      'Organizing sports and games activities and facilitating student participation at the University level.',
      'Attesting student certificates and official documents as required.',
    ];

    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Dean Student Welfare',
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
                  'DEAN STUDENT WELFARE',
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
                        'assets/images/dmk.jfif',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Center(
                          child: Icon(
                            Icons.groups_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 64,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Dr. D Mahesh Kumar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'BE, M.Tech., Ph.D.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.goldenAccent,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Dean Students Welfare and Professor\nDept. of ECE, JSSATEB',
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
                          onTap: () => _launchEmail('dean_studentswelfare@jssateb.ac.in'),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                              SizedBox(width: 4),
                              Text(
                                'dean_studentswelfare@jssateb.ac.in',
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
                          onTap: () => _launchPhone('9448229773'),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                              SizedBox(width: 4),
                              Text(
                                '9448229773',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: JSSColors.textDark,
                                  fontWeight: FontWeight.bold,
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
                              Icon(Icons.phone_in_talk_rounded, size: 14, color: JSSColors.primaryMaroon),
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
                          'Message from Dean Student Welfare',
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
                      'The Dean of Students’ Welfare is responsible for addressing the needs and concerns of students and fostering a supportive campus environment. The Dean primarily focuses on non-academic matters and plays a key role in planning, organizing, and coordinating various student-related activities within the college.',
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
                      'The Office of the Dean of Students’ Welfare provides a structured framework that enables students to explore and exercise the opportunities and responsibilities available to them during their time at the institution. The office also acts as a vital link between the college administration, faculty members, and student representatives, ensuring effective communication and collaboration across the campus community.',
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
                      'Student life extends far beyond academics. It is a transformative phase where students not only gain knowledge in their chosen disciplines but also learn to adapt to new environments, build lifelong friendships, and develop essential skills and values that shape their future. The Office of the Dean of Students’ Welfare at JSSATEB is committed to supporting students in realizing their full potential in every dimension of their growth.',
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
                      'The institution proudly upholds a strong tradition of encouraging students to actively participate in extracurricular activities, leisure engagements, and, most prominently, major cultural and technical festivals. The remarkable success of these events reflects the students’ growing confidence, leadership abilities, teamwork, and self-reliance, as they take initiative and responsibility in planning and executing them with dedication and enthusiasm.',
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

              // Responsibilities Section Card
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
                          Icons.checklist_rtl_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Key Responsibilities',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ...List.generate(responsibilities.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${index + 1}. ',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                                color: JSSColors.primaryMaroon,
                                height: 1.5,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                responsibilities[index],
                                style: const TextStyle(
                                  color: JSSColors.textDark,
                                  fontSize: 13.5,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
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
                          'ROLES AND RESPONSIBILITIES of DEAN_STUDENT_WELFARE',
                          'assets/pdf/Roles & responsibilities.pdf',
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
                        'Click Here : ROLES AND RESPONSIBILITIES of DEAN_STUDENT_WELFARE',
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
