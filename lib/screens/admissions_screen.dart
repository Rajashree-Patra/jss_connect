import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import '../widgets/official_resource_sections.dart';
import 'pdf_viewer_screen.dart';

class AdmissionsScreen extends StatelessWidget {
  const AdmissionsScreen({super.key});

  Future<void> _launchOfficialPage(BuildContext context, String url) async {
    try {
      final launched = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the official admission page.'),
          ),
        );
      }
    } catch (error) {
      debugPrint('Could not open official admission page $url: $error');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the official admission page.'),
          ),
        );
      }
    }
  }

  void _openPdfAsset(BuildContext context, String label, String fileName) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => PdfViewerScreen.asset(
          title: label,
          assetPath: 'assets/pdf/$fileName',
        ),
      ),
    );
  }

  void _showUndergraduateDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.90,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: JSSColors.primaryMaroon,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: JSSColors.goldenAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'UNDERGRADUATE PROGRAMMES',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Under Graduate B.E. Programs',
              style: TextStyle(
                color: JSSColors.goldenAccent,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Text(
                        'JSS Academy of Technical Education, Bengaluru offers comprehensive Bachelor of Engineering (B.E.) degree programs affiliated to VTU, Belagavi and approved by AICTE.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Programmes / Courses & Sanctioned Intake',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                      ),
                      columnWidths: const {
                        0: FixedColumnWidth(48),
                        1: FlexColumnWidth(5),
                        2: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Sl.No',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Name of the Programme/Courses',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Intake',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Civil Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '60',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '2',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Mechanical Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '60',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '3',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Information Science & Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '180',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '4',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Computer Science & Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '240',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '5',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Electronics & Instrumentation Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '60',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '6',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Electronics & Communication Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '180',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '7',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Computer Science & Engineering (AI & ML)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '120',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '8',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Robotics and Automation',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                '30',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Seat Quotas & Allocation',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• 45% of seats filled by Government of Karnataka through KEA via CET ranking.\n'
                      '• 30% of seats filled through COMEDK.\n'
                      '• 25% seats through Management quota.\n'
                      '• In addition to sanctioned intake, 10% seats are allotted under lateral entry quota.\n'
                      '• 5% seats allotted by KEA under Super Numerary Quota (SNQ) as per Govt order.\n'
                      '• PMSS quota for J&K students (AICTE verified).',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13.5,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Duration & Eligibility',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Duration:\n'
                      '• 4 years (8 Semesters)\n\n'
                      'Eligibility:\n'
                      '• Passed PUC / 10+2 examination with Physics and Mathematics as compulsory subjects along with Chemistry / Computer Science / Electronics / Biotechnology / Biology, with at least 45% marks (40% for reserved category).\n'
                      '• Lateral Entry to 2nd Year B.E.: Passed Diploma examination from an AICTE approved institution with at least 50% marks (45% reserved) in appropriate branch.\n'
                      '• Management Quota: Students should have compulsorily appeared in CET / COMEDK / JEE or any entrance test for professional programs.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13.5,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Fee Structure (PDF Documents)',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildPdfLink(
                      context,
                      'COMEDK FEE Structure',
                      'comedk_fee.pdf',
                    ),
                    _buildPdfLink(
                      context,
                      'MANAGEMENT FEE Structure',
                      'management_fee.pdf',
                    ),
                    _buildPdfLink(context, 'CET FEE Structure', 'cet_fee.pdf'),
                    _buildPdfLink(
                      context,
                      'DCET FEE Structure',
                      'dcet_fee.pdf',
                    ),
                    _buildPdfLink(
                      context,
                      'OTHER FEE Breakup',
                      'other_fee_breakup.pdf',
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Original Documents for B.E Admissions',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Following original documents along with 5 sets of Attested photocopies to be submitted to Admission Section and required fee to be paid in cash counter:',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildPdfLink(
                      context,
                      'View Original Document Checklist (PDF)',
                      'original_documents_checklist.pdf',
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPdfLink(BuildContext context, String label, String fileName) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => _openPdfAsset(context, label, fileName),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: JSSColors.goldenAccent.withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.picture_as_pdf,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.download,
                color: JSSColors.goldenAccent,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResearchDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.88,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: JSSColors.primaryMaroon,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: JSSColors.goldenAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'RESEARCH PROGRAMMES',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Doctoral (Ph.D.) Research Centers',
              style: TextStyle(
                color: JSSColors.goldenAccent,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Text(
                        'JSSATEB research strength lies in the strength of the Faculty, Research Scholars and Students in addition to extensive modern facilities and collaboration with leading academic and research organizations. JSSATEB encourages faculty and student to engage in research activities thereby promoting research culture.\n\n'
                        'The institution has research centers in every department recognized by Visvesvaraya Technological University (VTU), Belagavi offering PhD and M.Sc. (Engg) by research.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Departments Offering Research Programs',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...[
                      'Department of Civil Engineering',
                      'Department of Computer Science and Engineering',
                      'Department of Electronics & Communication Engineering',
                      'Department of Electronics & Instrumentation Engineering',
                      'Department of Engineering Physics',
                      'Department of Engineering Chemistry',
                      'Department of Industrial Engineering and Management',
                      'Department of Engineering Mathematics',
                      'Department of Mechanical Engineering',
                      'Department of Master of Business Administration',
                    ].map(
                      (dept) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.arrow_right,
                              color: JSSColors.goldenAccent,
                              size: 20,
                            ),
                            Expanded(
                              child: Text(
                                dept,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Facility in Research Centre',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Faculty members are encouraged to involve UG/PG students in research projects.\n'
                      '• Research Centre of the department features advanced research labs.\n'
                      '• Research progress is monitored by the concerned research guide and the DC Committee.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Admission Categories for Ph.D.',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Full-Time: Candidates who shall pursue Ph.D. research on a full-time basis.\n'
                      '• Part-Time: In-service candidates having a minimum professional experience of one year after UG Degree from recognized Engineering Colleges, Universities, or research staff of public/private organizations (Refer VTU guidelines).',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Eligibility & Guidelines',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Candidates shall possess a Master’s Degree in Engineering / Technology / Science or equivalent from VTU or any recognized University with minimum CGPA as per VTU norms.\nFor official guidelines visit: https://vtu.ac.in/en/',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEveningCollegeDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.88,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: JSSColors.primaryMaroon,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: JSSColors.goldenAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'WORKING PROFESSIONALS PROGRAMME',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'B.E. Evening Programme for Working Professionals',
              style: TextStyle(
                color: JSSColors.goldenAccent,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Text(
                        'JSS Academy of Technical Education, Bengaluru offers an Evening B.E. Programme for Working Professionals, enabling diploma holders and employed technical professionals to pursue an engineering degree without leaving their career.\n\n'
                        'Affiliated to VTU, designed to support working individuals wishing to upgrade their academic qualification and technical career prospects.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Programmes Offered & Intake',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                      ),
                      columnWidths: const {
                        0: FixedColumnWidth(50),
                        1: FlexColumnWidth(4),
                        2: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Sl.No',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Programme',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Intake',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Computer Science and Engineering',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '60',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '2',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'CSE (Artificial Intelligence & Machine Learning)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '30',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Key Benefits',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Career Advancement: Pursuit of higher education without breaking employment.\n'
                      '• Industry-Relevant Learning: Tailored for Bengaluru’s robust tech ecosystem.\n'
                      '• Skill Enhancement: Strengthen technical, analytical & managerial expertise.\n'
                      '• Recognized Degree: VTU-affiliated curriculum and degree with official recognition.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Eligibility & Structure',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Education: Diploma in Engineering / Technology in a relevant branch.\n'
                      '• Employment Status: Currently employed full-time in industry, public/private sector.\n'
                      '• Work Experience: Minimum 2 years of relevant work experience as per AICTE/VTU norms.\n'
                      '• Age Limit: No upper age limit. Apply through DCET 2026.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Class Timings',
                      style: TextStyle(
                        color: JSSColors.goldenAccent,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                      ),
                      columnWidths: const {
                        0: FlexColumnWidth(3),
                        1: FlexColumnWidth(3),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Day',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Timings',
                                style: TextStyle(
                                  color: JSSColors.goldenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Monday to Friday',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '5:45 PM to 9:15 PM',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                'Saturday',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Text(
                                '9:00 AM to 1:00 PM',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Admission Information & Contact',
                            style: TextStyle(
                              color: JSSColors.goldenAccent,
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Admission is through DCET 2026 under Working Professional category.\n'
                            'DCET Code: E706 (Enter code E706 while applying)\n\n'
                            'Contact Person: Dr. Abhilash C B\n'
                            'Mobile: 9986721751',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              height: 1.45,
                              fontWeight: FontWeight.w600,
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
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Admissions 2026-27',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Explore the comprehensive undergraduate, postgraduate, evening, and doctoral programs offered at JSSATE Bengaluru.',
            style: TextStyle(
              color: JSSColors.textMuted,
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),

          // 1. UG (Clickable to show official Undergraduate B.E. details & PDF links)
          _buildProgramCard(
            title: 'Undergraduate (B.E.) Programs',
            subtitle: 'Bachelor of Engineering in 8 disciplines. Tap to view full details & fee structure →',
            icon: Icons.school_outlined,
            intake: 'Total 60+ seats per branch',
            duration: '4 Years',
            onTap: () => _showUndergraduateDetails(context),
          ),
          const SizedBox(height: 14),

          // 2. PG
          _buildProgramCard(
            title: 'Postgraduate (MBA & MCA)',
            subtitle: 'Master of Business Administration and Master of Computer Applications.',
            icon: Icons.business_center_outlined,
            intake: '60 - 120 seats',
            duration: '2 Years',
            onTap: () => _launchOfficialPage(
              context,
              'https://jssateb.ac.in/pview/post_graduate',
            ),
          ),
          const SizedBox(height: 14),

          // 3. Evening
          _buildProgramCard(
            title: 'B.E. Evening College Programs',
            subtitle: 'Specialized engineering courses for working professionals. Tap to view full details →',
            icon: Icons.nightlight_outlined,
            intake: '60 & 30 seats',
            duration: '3 - 4 Years',
            onTap: () => _showEveningCollegeDetails(context),
          ),
          const SizedBox(height: 14),

          // 4. Research
          _buildProgramCard(
            title: 'Doctoral (Ph.D.) Research Centers',
            subtitle: 'VTU-affiliated research centers across multiple disciplines. Tap to view full details →',
            icon: Icons.science_outlined,
            intake: 'As per VTU norms',
            duration: '3+ Years',
            onTap: () => _showResearchDetails(context),
          ),

          const SizedBox(height: 28),

          // Official Admissions Help Desk / Contact Box
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Admissions Help Desk / Contact',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'JSSATEB Admissions for the year 2026-27 is open for both Undergraduate and Postgraduate programs. For admission related information parents/students are requested to contact any of the below mentioned admission committee members.\n\nThe admission office is open for admission assistance between 9 am and 4.45 pm from Monday to Friday & 9 AM to 1 PM on Saturdays.',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 13.5,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'For B.E. Management Quota Seats contact:',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 8),
                _buildContactTable([
                  {'sl': '1', 'name': 'Principal', 'phone': '9480057349'},
                  {'sl': '2', 'name': 'Veeresh C S', 'phone': '9900928583'},
                  {
                    'sl': '3',
                    'name': 'Dr. T S Nanjundeswaraswamy',
                    'phone': '9916253458',
                  },
                ]),
                const SizedBox(height: 8),
                const Text(
                  'You can send your admission queries to email id: admissions.jssateb@gmail.com',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'For MBA Management Quota Seats contact:',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 8),
                _buildContactTable([
                  {'sl': '1', 'name': 'Principal', 'phone': '9480057349'},
                  {'sl': '2', 'name': 'Veeresh C S', 'phone': '9900928583'},
                  {
                    'sl': '3',
                    'name': 'Dr. T S Nanjundeswaraswamy',
                    'phone': '9916253458',
                  },
                ]),
                const SizedBox(height: 8),
                const Text(
                  'You can send your admission queries to email id: admissions.jssateb@gmail.com',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),
          const OfficialResourceSections(
            groups: [
              OfficialResourceGroup(
                title: 'Official Admission Pages',
                icon: Icons.school_outlined,
                resources: [
                  OfficialResource(
                    title: 'Under Graduate Programs',
                    url: 'https://jssateb.ac.in/pview/graduate',
                  ),
                  OfficialResource(
                    title: 'Post Graduate Programs',
                    url: 'https://jssateb.ac.in/pview/post_graduate',
                  ),
                  OfficialResource(
                    title: 'Evening College for Working Professionals',
                    url: 'https://jssateb.ac.in/pview/evening_college',
                  ),
                  OfficialResource(
                    title: 'Research Programs',
                    url: 'https://jssateb.ac.in/pview/research_program',
                  ),
                  OfficialResource(
                    title: 'Admission Help Desk / Contact',
                    url: 'https://jssateb.ac.in/pview/help_desk',
                  ),
                ],
              ),
              OfficialResourceGroup(
                title: 'Official Fee Structures & Admission Documents',
                icon: Icons.picture_as_pdf_outlined,
                resources: [
                  OfficialResource(
                    title: 'COMEDK Fee Structure 2026-27',
                    url: 'https://jssateb.ac.in/assets/COMED-K FEE 2026-27.pdf',
                  ),
                  OfficialResource(
                    title: 'Management Fee Structure 2026-27',
                    url: 'https://jssateb.ac.in/assets/MGMT FEE 2026-27.pdf',
                  ),
                  OfficialResource(
                    title: 'CET Fee Structure 2026-27',
                    url: 'https://jssateb.ac.in/assets/CET FEE 2026-27.pdf',
                  ),
                  OfficialResource(
                    title: 'DCET / Lateral Entry Fee Structure',
                    url: 'https://jssateb.ac.in/assets/Lateral Entry Fee 2025-56.pdf',
                  ),
                  OfficialResource(
                    title: 'Other Fee Breakup 2026-27',
                    url: 'https://jssateb.ac.in/assets/Other FEE 2026-27.pdf',
                  ),
                  OfficialResource(
                    title: 'Original Documents Checklist',
                    url: 'https://jssateb.ac.in/assets/admission documents req 2024.pdf',
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildContactTable(List<Map<String, String>> contacts) {
    return Table(
      border: TableBorder.all(
        color: JSSColors.goldenAccent.withValues(alpha: 0.5),
      ),
      columnWidths: const {
        0: FixedColumnWidth(48),
        1: FlexColumnWidth(4),
        2: FlexColumnWidth(3),
      },
      children: [
        const TableRow(
          decoration: BoxDecoration(color: Color(0x22C99619)),
          children: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Sl.No',
                style: TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Name',
                style: TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Contact No.',
                style: TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        ...contacts.map(
          (c) => TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  c['sl']!,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  c['name']!,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  c['phone']!,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgramCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String intake,
    required String duration,
    VoidCallback? onTap,
  }) {
    final cardContent = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.55),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, color: JSSColors.primaryMaroon, size: 24),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15.5,
                          color: JSSColors.primaryMaroon,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    if (onTap != null)
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: JSSColors.goldenAccent,
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 13.5,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.people,
                          color: JSSColors.primaryMaroon,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Intake: $intake',
                          style: const TextStyle(
                            color: JSSColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.timer,
                          color: JSSColors.primaryMaroon,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Duration: $duration',
                          style: const TextStyle(
                            color: JSSColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: cardContent,
      );
    }
    return cardContent;
  }
}
