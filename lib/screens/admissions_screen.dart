import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'information_science_department_screen.dart';
import 'electronics_communication_department_screen.dart';
import 'mca_department_screen.dart';
import 'mba_department_screen.dart';

class AdmissionsScreen extends StatelessWidget {
  final ScrollController? scrollController;

  const AdmissionsScreen({super.key, this.scrollController});

  Future<void> _openPdfAsset(BuildContext context, String label, String fileName) async {
    try {
      final byteData = await rootBundle.load('assets/pdf/$fileName');
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

      final result = await OpenFilex.open(tempFile.path);
      if (result.type != ResultType.done && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open $label: ${result.message}'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('PDF OPEN ERROR: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Unable to open $fileName. Please ensure the file exists in assets/pdf/'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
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
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: const Text(
                        'JSS Academy of Technical Education, Bengaluru offers comprehensive Bachelor of Engineering (B.E.) degree programs affiliated to VTU, Belagavi and approved by AICTE.',
                        style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Programmes / Courses & Sanctioned Intake',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                      columnWidths: const {
                        0: FixedColumnWidth(48),
                        1: FlexColumnWidth(5),
                        2: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Sl.No', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Name of the Programme/Courses', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Intake', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                          ],
                        ),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('1', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Civil Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('60', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('2', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Mechanical Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('60', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('3', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Information Science & Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('180', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('4', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Computer Science & Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('240', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('5', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Electronics & Instrumentation Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('60', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('6', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Electronics & Communication Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('180', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('7', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Computer Science & Engineering (AI & ML)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('120', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('8', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Robotics and Automation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('30', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Seat Quotas & Allocation',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• 45% of seats filled by Government of Karnataka through KEA via CET ranking.\n'
                      '• 30% of seats filled through COMEDK.\n'
                      '• 25% seats through Management quota.\n'
                      '• In addition to sanctioned intake, 10% seats are allotted under lateral entry quota.\n'
                      '• 5% seats allotted by KEA under Super Numerary Quota (SNQ) as per Govt order.\n'
                      '• PMSS quota for J&K students (AICTE verified).',
                      style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Duration & Eligibility',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Duration:\n'
                      '• 4 years (8 Semesters)\n\n'
                      'Eligibility:\n'
                      '• Passed PUC / 10+2 examination with Physics and Mathematics as compulsory subjects along with Chemistry / Computer Science / Electronics / Biotechnology / Biology, with at least 45% marks (40% for reserved category).\n'
                      '• Lateral Entry to 2nd Year B.E.: Passed Diploma examination from an AICTE approved institution with at least 50% marks (45% reserved) in appropriate branch.\n'
                      '• Management Quota: Students should have compulsorily appeared in CET / COMEDK / JEE or any entrance test for professional programs.',
                      style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Fee Structure (PDF Documents)',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    _buildPdfLink(context, 'COMEDK FEE Structure', 'comedk_fee.pdf'),
                    _buildPdfLink(context, 'MANAGEMENT FEE Structure', 'management_fee.pdf'),
                    _buildPdfLink(context, 'CET FEE Structure', 'cet_fee.pdf'),
                    _buildPdfLink(context, 'DCET FEE Structure', 'dcet_fee.pdf'),
                    _buildPdfLink(context, 'OTHER FEE Breakup', 'other_fee_breakup.pdf'),
                    const SizedBox(height: 22),
                    const Text(
                      'Original Documents for B.E Admissions',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Following original documents along with 5 sets of Attested photocopies to be submitted to Admission Section and required fee to be paid in cash counter:',
                      style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.4),
                    ),
                    const SizedBox(height: 10),
                    _buildPdfLink(context, 'View Original Document Checklist (PDF)', 'original_documents_checklist.pdf'),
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
            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 20),
                  const SizedBox(width: 10),
                  Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                ],
              ),
              const Icon(Icons.download, color: JSSColors.goldenAccent, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  void _showPostgraduateDetails(BuildContext context) {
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
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: JSSColors.goldenAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'POSTGRADUATE PROGRAMMES',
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
              'Post Graduate (PG) Programmes',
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
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: const Text(
                        'JSS Academy of Technical Education, Bengaluru offers premier Postgraduate (PG) degree programs affiliated to Visvesvaraya Technological University (VTU), Belagavi and approved by AICTE, New Delhi.',
                        style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Programmes & Sanctioned Intake',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                      columnWidths: const {
                        0: FixedColumnWidth(48),
                        1: FlexColumnWidth(5),
                        2: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Sl.No', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Name of the Programme', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Intake', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 12))),
                          ],
                        ),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('1', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('MBA - Master of Business Administration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('120', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('2', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Department of VLSI Design (M.Tech. VLSI Design & Embedded Systems)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('3', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('Data Science (M.Tech. Data Science)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                        TableRow(children: [Padding(padding: EdgeInsets.all(8.0), child: Text('4', style: TextStyle(color: Colors.white70, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('MCA - Master of Computer Applications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12))), Padding(padding: EdgeInsets.all(8.0), child: Text('60', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)))]),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Postgraduate Options & Disciplines',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    _buildPgOptionCard(
                      title: '1. MBA (Master of Business Administration)',
                      abbreviation: 'MBA: Master of Business Administration',
                      description: 'Equips future corporate leaders and entrepreneurs with strategic management, financial analysis, marketing intelligence, and operational leadership capabilities.',
                      duration: '2 Years (4 Semesters)',
                      intake: '120 Seats',
                      specializations: 'Finance, Marketing, Human Resources, Digital Marketing & Analytics',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MbaDepartmentScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildPgOptionCard(
                      title: '2. Department of VLSI Design',
                      abbreviation: 'M.Tech. in VLSI Design & Embedded Systems (Department of VLSI Design)',
                      description: 'Specialized postgraduate degree focusing on advanced semiconductor circuit design, system-on-chip (SoC) architectures, FPGA synthesis, and embedded hardware security.',
                      duration: '2 Years (4 Semesters)',
                      intake: '18 Seats',
                      specializations: 'Low Power VLSI Design, Hardware Security, Embedded Systems & System-on-Chip (SoC)',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ElectronicsCommunicationDepartmentScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildPgOptionCard(
                      title: '3. Data Science',
                      abbreviation: 'M.Tech. in Data Science',
                      description: 'Cutting-edge program covering big data engineering, predictive modeling, artificial intelligence algorithms, statistical data analysis, and deep learning neural networks.',
                      duration: '2 Years (4 Semesters)',
                      intake: '18 Seats',
                      specializations: 'Big Data Analytics, Machine Learning, Artificial Intelligence, Statistical Modeling',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const InformationScienceDepartmentScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildPgOptionCard(
                      title: '4. MCA (Master of Computer Applications)',
                      abbreviation: 'MCA: Master of Computer Applications',
                      description: 'Comprehensive IT degree preparing software engineers in modern computing, web technologies, database management, cloud computing, and full-stack software development.',
                      duration: '2 Years (4 Semesters)',
                      intake: '60 Seats',
                      specializations: 'Full-Stack Software Development, Cloud Computing, Database Administration, Web Technologies',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const McaDepartmentScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Eligibility & Admission Process',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Admission through PGCET (Karnataka Examinations Authority - KEA) & Management Quota.\n'
                      '• MBA (Master of Business Administration): Passed Bachelor’s Degree of minimum 3 years duration with at least 50% marks (45% for SC/ST/Category-1 Karnataka candidates).\n'
                      '• MCA (Master of Computer Applications): Passed BCA / Bachelor Degree in Computer Science Engineering or equivalent Degree, OR passed B.Sc / B.Com / B.A with Mathematics at 10+2 Level or at Graduation Level with at least 50% marks (45% for Karnataka SC/ST/Cat-1).\n'
                      '• M.Tech (Department of VLSI Design / Data Science): Passed B.E. / B.Tech in relevant discipline with minimum 50% aggregate marks (45% for SC/ST/Cat-1 Karnataka candidates) and valid PGCET / GATE score.',
                      style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.5),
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

  Widget _buildPgOptionCard({
    required String title,
    required String abbreviation,
    required String description,
    required String duration,
    required String intake,
    required String specializations,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 15),
                    ),
                  ),
                  if (onTap != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'View Screen',
                          style: TextStyle(color: JSSColors.goldenAccent, fontSize: 11, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 12),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                abbreviation,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.timer_outlined, color: JSSColors.goldenAccent, size: 16),
                  const SizedBox(width: 6),
                  Text(duration, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 16),
                  const Icon(Icons.people_alt_outlined, color: JSSColors.goldenAccent, size: 16),
                  const SizedBox(width: 6),
                  Text(intake, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Specializations / Focus: $specializations',
                style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.35),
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
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: const Text(
                        'JSSATEB research strength lies in the strength of the Faculty, Research Scholars and Students in addition to extensive modern facilities and collaboration with leading academic and research organizations. JSSATEB encourages faculty and student to engage in research activities thereby promoting research culture.\n\n'
                        'The institution has research centers in every department recognized by Visvesvaraya Technological University (VTU), Belagavi offering PhD and M.Sc. (Engg) by research.',
                        style: TextStyle(color: Colors.white, fontSize: 14.5, height: 1.5, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Departments Offering Research Programs',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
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
                    ].map((dept) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              const Icon(Icons.arrow_right, color: JSSColors.goldenAccent, size: 20),
                              Expanded(child: Text(dept, style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600))),
                            ],
                          ),
                        )),
                    const SizedBox(height: 22),
                    const Text(
                      'Facility in Research Centre',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Faculty members are encouraged to involve UG/PG students in research projects.\n'
                      '• Research Centre of the department features advanced research labs.\n'
                      '• Research progress is monitored by the concerned research guide and the DC Committee.',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Admission Categories for Ph.D.',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Full-Time: Candidates who shall pursue Ph.D. research on a full-time basis.\n'
                      '• Part-Time: In-service candidates having a minimum professional experience of one year after UG Degree from recognized Engineering Colleges, Universities, or research staff of public/private organizations (Refer VTU guidelines).',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Eligibility & Guidelines',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Candidates shall possess a Master’s Degree in Engineering / Technology / Science or equivalent from VTU or any recognized University with minimum CGPA as per VTU norms.\nFor official guidelines visit: https://vtu.ac.in/en/',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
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
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: const Text(
                        'JSS Academy of Technical Education, Bengaluru offers an Evening B.E. Programme for Working Professionals, enabling diploma holders and employed technical professionals to pursue an engineering degree without leaving their career.\n\n'
                        'Affiliated to VTU, designed to support working individuals wishing to upgrade their academic qualification and technical career prospects.',
                        style: TextStyle(color: Colors.white, fontSize: 14.5, height: 1.5, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Programmes Offered & Intake',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                      columnWidths: const {
                        0: FixedColumnWidth(50),
                        1: FlexColumnWidth(4),
                        2: FlexColumnWidth(2),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Sl.No', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Programme', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Intake', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 13))),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('1', style: TextStyle(color: Colors.white70, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Computer Science and Engineering', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('60', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('2', style: TextStyle(color: Colors.white70, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('CSE (Artificial Intelligence & Machine Learning)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('30', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Key Benefits',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Career Advancement: Pursuit of higher education without breaking employment.\n'
                      '• Industry-Relevant Learning: Tailored for Bengaluru’s robust tech ecosystem.\n'
                      '• Skill Enhancement: Strengthen technical, analytical & managerial expertise.\n'
                      '• Recognized Degree: VTU-affiliated curriculum and degree with official recognition.',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Eligibility & Structure',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Education: Diploma in Engineering / Technology in a relevant branch.\n'
                      '• Employment Status: Currently employed full-time in industry, public/private sector.\n'
                      '• Work Experience: Minimum 2 years of relevant work experience as per AICTE/VTU norms.\n'
                      '• Age Limit: No upper age limit. Apply through DCET 2026.',
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Class Timings',
                      style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    Table(
                      border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                      columnWidths: const {
                        0: FlexColumnWidth(3),
                        1: FlexColumnWidth(3),
                      },
                      children: const [
                        TableRow(
                          decoration: BoxDecoration(color: Color(0x44C99619)),
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Day', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Timings', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 13))),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Monday to Friday', style: TextStyle(color: Colors.white, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('5:45 PM to 9:15 PM', style: TextStyle(color: Colors.white, fontSize: 13))),
                          ],
                        ),
                        TableRow(
                          children: [
                            Padding(padding: EdgeInsets.all(10.0), child: Text('Saturday', style: TextStyle(color: Colors.white, fontSize: 13))),
                            Padding(padding: EdgeInsets.all(10.0), child: Text('9:00 AM to 1:00 PM', style: TextStyle(color: Colors.white, fontSize: 13))),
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
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Admission Information & Contact',
                            style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 15),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Admission is through DCET 2026 under Working Professional category.\n'
                            'DCET Code: E706 (Enter code E706 while applying)\n\n'
                            'Contact Person: Dr. Abhilash C B\n'
                            'Mobile: 9986721751',
                            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.45, fontWeight: FontWeight.w600),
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
        controller: scrollController,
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
            style: TextStyle(color: JSSColors.textMuted, fontSize: 13.5, fontWeight: FontWeight.w500),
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

          // 2. PG (Clickable to show official Postgraduate details: MBA, Department of VLSI Design, Data Science, MCA)
          _buildProgramCard(
            title: 'Postgraduate Programs',
            subtitle: 'MBA, Department of VLSI Design, Data Science & MCA. Tap to view full details →',
            icon: Icons.business_center_outlined,
            intake: '18 - 120 seats',
            duration: '2 Years',
            onTap: () => _showPostgraduateDetails(context),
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
                  {'sl': '3', 'name': 'Dr. T S Nanjundeswaraswamy', 'phone': '9916253458'},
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
                  {'sl': '3', 'name': 'Dr. T S Nanjundeswaraswamy', 'phone': '9916253458'},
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

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildContactTable(List<Map<String, String>> contacts) {
    return Table(
      border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      columnWidths: const {
        0: FixedColumnWidth(48),
        1: FlexColumnWidth(4),
        2: FlexColumnWidth(3),
      },
      children: [
        const TableRow(
          decoration: BoxDecoration(color: Color(0x22C99619)),
          children: [
            Padding(padding: EdgeInsets.all(8.0), child: Text('Sl.No', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12))),
            Padding(padding: EdgeInsets.all(8.0), child: Text('Name', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12))),
            Padding(padding: EdgeInsets.all(8.0), child: Text('Contact No.', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12))),
          ],
        ),
        ...contacts.map((c) => TableRow(
              children: [
                Padding(padding: const EdgeInsets.all(8.0), child: Text(c['sl']!, style: const TextStyle(color: JSSColors.textDark, fontWeight: FontWeight.w600, fontSize: 12))),
                Padding(padding: const EdgeInsets.all(8.0), child: Text(c['name']!, style: const TextStyle(color: JSSColors.textDark, fontWeight: FontWeight.w700, fontSize: 12))),
                Padding(padding: const EdgeInsets.all(8.0), child: Text(c['phone']!, style: const TextStyle(color: JSSColors.textDark, fontWeight: FontWeight.w700, fontSize: 12))),
              ],
            )),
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
        color: JSSColors.primaryMaroon.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, color: JSSColors.goldenAccent, size: 24),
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
                          color: JSSColors.goldenAccent,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    if (onTap != null)
                      const Icon(Icons.arrow_forward_ios, size: 14, color: JSSColors.goldenAccent),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white,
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
                        const Icon(Icons.people, color: JSSColors.goldenAccent, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'Intake: $intake',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.5),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.timer, color: JSSColors.goldenAccent, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'Duration: $duration',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.5),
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
