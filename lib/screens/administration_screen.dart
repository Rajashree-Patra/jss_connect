import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'principal_message_screen.dart';
import 'joint_director_message_screen.dart';

class AdminOfficer {
  final String name;
  final String designation;
  final String department;
  final String email;
  final String phone;
  final String imagePath;

  const AdminOfficer({
    required this.name,
    required this.designation,
    required this.department,
    required this.email,
    required this.phone,
    required this.imagePath,
  });
}

class AdministrationScreen extends StatefulWidget {
  const AdministrationScreen({super.key});

  @override
  State<AdministrationScreen> createState() => _AdministrationScreenState();
}

class _AdministrationScreenState extends State<AdministrationScreen> {
  final Set<int> _expandedIndices = {};

  final List<AdminOfficer> _officers = const [
    AdminOfficer(
      name: 'Dr. H R Mahadevaswamy',
      designation: 'Joint Director (TED)',
      department: 'Technical Education Division, JSSMVP',
      email: 'jointdirector@jssateb.ac.in',
      phone: '+91-821-2548211',
      imagePath: 'assets/images/jointdirector.png',
    ),
    AdminOfficer(
      name: 'Dr. P Mallu',
      designation: 'Principal',
      department: 'JSS Academy of Technical Education, Bengaluru',
      email: 'principal@jssateb.ac.in',
      phone: '080-28612565 / 28611702',
      imagePath: 'assets/images/PRINCIPAL.jpg',
    ),
    AdminOfficer(
      name: 'Mr. Veeresh C S',
      designation: 'Administrative Officer',
      department: 'Administrative Branch, JSSATEB',
      email: 'ao@jssateb.ac.in',
      phone: '080-28612565 Ext: 102',
      imagePath: 'assets/images/logo.png',
    ),
  ];

  final List<Map<String, dynamic>> _sections = [
    {
      'title': 'ESTABLISHMENT & GENERAL ADMINISTRATION',
      'paragraphs': [
        'Manages staff recruitment, service registers, leave management, service benefits, statutory compliances, and general campus administration.',
        'Facilitates faculty welfare schemes, AICTE/VTU administrative approvals, and institutional correspondence.',
      ],
    },
    {
      'title': 'ACCOUNTS & FINANCE SECTION',
      'paragraphs': [
        'Oversees student fee collection, tuition fee receipts, payroll management, financial audits, and government scholarship disbursements.',
        'Manages institutional budgeting, research grant accounting, and vendor payments through computerized Tally ERP integration.',
      ],
    },
    {
      'title': 'ACADEMIC & ADMISSIONS CELL',
      'paragraphs': [
        'Handles undergraduate and postgraduate admissions under KEA CET, COMEDK, and Management quotas as per VTU and Govt. of Karnataka guidelines.',
        'Maintains student enrollment records, eligibility verification, VTU registration, and academic transfer documentation.',
      ],
    },
    {
      'title': 'EXAMINATION & ASSESSMENT WING',
      'paragraphs': [
        'Coordinates VTU semester examination center operations, CIE internal test schedules, answer script valuation, and hall ticket issuance.',
        'Manages academic marks entry, VTU internal assessment submissions, and student grade card distribution.',
      ],
    },
  ];

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Center(
                child: Text(
                  'INSTITUTIONAL ADMINISTRATION',
                  style: TextStyle(
                    fontSize: 20,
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
                  'Leadership, Administrative Officers & Branch Divisions',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Leadership Messages Quick Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PrincipalMessageScreen(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: JSSColors.primaryMaroon,
                        side: const BorderSide(color: JSSColors.goldenAccent, width: 1.2),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                      ),
                      icon: const Icon(Icons.record_voice_over_rounded, size: 18),
                      label: const Text(
                        'Principal Message',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const JointDirectorMessageScreen(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: JSSColors.primaryMaroon,
                        side: const BorderSide(color: JSSColors.goldenAccent, width: 1.2),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                      ),
                      icon: const Icon(Icons.campaign_rounded, size: 18),
                      label: const Text(
                        'Joint Director',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Section Header
              const Text(
                'Administrative Officers',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 12),

              // Administrative Officers Cards
              ..._officers.map((officer) => _buildOfficerCard(officer)),

              const SizedBox(height: 22),

              // Section Header: Administrative Divisions
              const Text(
                'Administrative Divisions & Functions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 12),

              // Expandable Administrative Sections (ATAL FDP Design Tile)
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _sections.length,
                itemBuilder: (context, index) {
                  final section = _sections[index];
                  final isExpanded = _expandedIndices.contains(index);
                  final title = section['title'] as String;
                  final paragraphs = section['paragraphs'] as List<String>;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.65),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            onTap: () => _toggleExpansion(index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 15,
                              ),
                              decoration: const BoxDecoration(
                                color: JSSColors.primaryMaroon,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.4,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    isExpanded
                                        ? Icons.remove_rounded
                                        : Icons.add_rounded,
                                    color: JSSColors.goldenAccent,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          AnimatedCrossFade(
                            firstChild: const SizedBox.shrink(),
                            secondChild: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              color: Colors.white,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: paragraphs.map((para) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Text(
                                      para,
                                      style: const TextStyle(
                                        color: JSSColors.textDark,
                                        fontSize: 13.5,
                                        height: 1.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            crossFadeState: isExpanded
                                ? CrossFadeState.showSecond
                                : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 220),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOfficerCard(AdminOfficer officer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
              color: JSSColors.surfaceWhite,
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              officer.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.person_rounded,
                color: JSSColors.primaryMaroon,
                size: 36,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  officer.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  officer.designation,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: JSSColors.goldenAccent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  officer.department,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: JSSColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    InkWell(
                      onTap: () => _launchEmail(officer.email),
                      child: Row(
                        children: [
                          const Icon(Icons.email_rounded,
                              size: 14, color: JSSColors.primaryMaroon),
                          const SizedBox(width: 4),
                          Text(
                            officer.email,
                            style: const TextStyle(
                              fontSize: 11,
                              color: JSSColors.primaryMaroon,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                InkWell(
                  onTap: () => _launchPhone(officer.phone),
                  child: Row(
                    children: [
                      const Icon(Icons.phone_rounded,
                          size: 14, color: JSSColors.primaryMaroon),
                      const SizedBox(width: 4),
                      Text(
                        officer.phone,
                        style: const TextStyle(
                          fontSize: 11,
                          color: JSSColors.textDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
