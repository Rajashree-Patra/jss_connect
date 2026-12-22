import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'principal_message_screen.dart';
import 'dean_academics_screen.dart';
import 'dean_research_screen.dart';
import 'dean_student_welfare_screen.dart';
import 'admin_officer_screen.dart';

class AdministrationScreen extends StatefulWidget {
  const AdministrationScreen({super.key});

  @override
  State<AdministrationScreen> createState() => _AdministrationScreenState();
}

class _AdministrationScreenState extends State<AdministrationScreen> {
  final List<Map<String, dynamic>> _adminSections = [
    {
      'title': 'Principal Office',
      'designation': 'Principal, JSSATEB',
      'officer': 'Dr. P Mallu',
      'email': 'principal@jssateb.ac.in',
      'phone': '080-28612565 / 28611702',
      'paragraphs': [
        'Dr. P Mallu leads JSSATE Bengaluru as Principal. The Principal\'s office oversees academic excellence, institutional accreditation (NAAC A+), faculty research, and strategic campus development.',
        'Official correspondence, student representations, and VTU academic policy communications are routed through the Principal\'s office.',
      ],
    },
    {
      'title': 'Dean Academics',
      'designation': 'Dean (Academics)',
      'officer': 'Dr. B.P. Shivakumar',
      'email': 'dean.academics@jssateb.ac.in',
      'phone': '080-28612565 Ext: 104',
      'paragraphs': [
        'The Office of Dean Academics oversees undergraduate & postgraduate academic programs, semester course registration, VTU syllabus implementation, and CIE internal evaluation compliance.',
        'Monitors academic progress, classroom instruction quality, student attendance thresholds (75% VTU mandatory rule), and academic calendars.',
      ],
    },
    {
      'title': 'Dean Research',
      'designation': 'Dean (Research & Development)',
      'officer': 'Dr. D. Mahesh',
      'email': 'dean.research@jssateb.ac.in',
      'phone': '080-28612565 Ext: 108',
      'paragraphs': [
        'The Dean Research office drives institutional R&D, VTU recognized Research Centers across 11 departments, Ph.D./M.S. scholar enrollments, and government research grants (VGST, AICTE, KSCST).',
        'Facilitates patent filing, intellectual property rights (IPR Cell), Scopus/SCI journal publications, and industry consultancy projects.',
      ],
    },
    {
      'title': 'Dean Student Welfare',
      'designation': 'Dean (Student Welfare & Activities)',
      'officer': 'Dr. D. Jayadevappa',
      'email': 'dsw@jssateb.ac.in',
      'phone': '080-28612565 Ext: 110',
      'paragraphs': [
        'The Dean Student Welfare (DSW) coordinates student co-curricular activities, cultural fests, NSS, Red Cross Society, Sports, and student clubs.',
        'Oversees the Student Mentoring Scheme, Anti-Ragging Committee, Equal Opportunity Cell, and student grievance redressal.',
      ],
    },
    {
      'title': 'Administrative Section',
      'designation': 'Administrative Officer',
      'officer': 'Mr. Veeresh C S',
      'email': 'ao@jssateb.ac.in',
      'phone': '080-28612565 Ext: 102',
      'paragraphs': [
        'The Administrative Branch handles staff recruitment, service registers, leave management, accounts & finance, fee collection, admissions, and general campus facility maintenance.',
        'Manages AICTE/VTU statutory approvals, scholarships disbursement, hostel administration, and campus security.',
      ],
    },
  ];

  Future<void> _launchEmail(String email) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch email: $e');
    }
  }

  void _showSectionModal(BuildContext context, Map<String, dynamic> section) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: JSSColors.surfaceWhite,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    section['title'] as String,
                    style: const TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: JSSColors.primaryMaroon),
                ),
              ],
            ),
            const Divider(color: JSSColors.goldenAccent, height: 16),
            const SizedBox(height: 8),
            Text(
              'Officer in Charge: ${section['officer']}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: JSSColors.goldenAccent,
              ),
            ),
            Text(
              section['designation'] as String,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: JSSColors.textMuted,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                InkWell(
                  onTap: () => _launchEmail(section['email'] as String),
                  child: Row(
                    children: [
                      const Icon(Icons.email_rounded, size: 16, color: JSSColors.primaryMaroon),
                      const SizedBox(width: 4),
                      Text(
                        section['email'] as String,
                        style: const TextStyle(
                          fontSize: 12,
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: (section['paragraphs'] as List<String>).map((para) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        para,
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.55,
                          color: JSSColors.textDark,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Administration',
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
              // Main Title
              const Center(
                child: Text(
                  'ACADEMIC & INSTITUTIONAL ADMINISTRATION',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Select an administrative division below to view details and contact information.',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // 5 Maroon Option Cards
              _buildMaroonOptionCard(
                title: 'Principal',
                subtitle: 'Principal\'s Office, Leadership & Messages',
                icon: Icons.school_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PrincipalMessageScreen(),
                    ),
                  );
                },
              ),
              _buildMaroonOptionCard(
                title: 'Dean Academics',
                subtitle: 'Curriculum, Syllabi & Academic Governance',
                icon: Icons.menu_book_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DeanAcademicsScreen(),
                    ),
                  );
                },
              ),
              _buildMaroonOptionCard(
                title: 'Dean Research',
                subtitle: 'VTU Research Centers, Grants & Patents',
                icon: Icons.biotech_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DeanResearchScreen(),
                    ),
                  );
                },
              ),
              _buildMaroonOptionCard(
                title: 'Dean Student Welfare',
                subtitle: 'Student Clubs, Mentoring & Activities',
                icon: Icons.groups_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DeanStudentWelfareScreen(),
                    ),
                  );
                },
              ),
              _buildMaroonOptionCard(
                title: 'Administrative Section',
                subtitle: 'AO Office, Establishment & Accounts',
                icon: Icons.admin_panel_settings_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminOfficerScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildMaroonOptionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.8),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: JSSColors.goldenAccent, size: 26),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: JSSColors.goldenAccent,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: JSSColors.goldenAccent,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
