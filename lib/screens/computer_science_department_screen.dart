import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ComputerScienceDepartmentScreen extends StatefulWidget {
  const ComputerScienceDepartmentScreen({super.key});

  @override
  State<ComputerScienceDepartmentScreen> createState() => _ComputerScienceDepartmentScreenState();
}

class _ComputerScienceDepartmentScreenState extends State<ComputerScienceDepartmentScreen> {
  final Set<String> _expandedSubSections = {};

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

  void _openImageViewer(BuildContext context, String assetPath, String title) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Container(
          decoration: BoxDecoration(
            color: JSSColors.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: JSSColors.goldenAccent, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                color: JSSColors.primaryMaroon,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                      tooltip: 'Close',
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.image_rounded, size: 48, color: JSSColors.textMuted),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    final isExpanded = _expandedSubSections.contains(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              if (isExpanded) {
                _expandedSubSections.remove(title);
              } else {
                _expandedSubSections.add(title);
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: Icon(icon, color: JSSColors.primaryMaroon, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w900,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: JSSColors.primaryMaroon,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  const Divider(color: JSSColors.goldenAccent, height: 1),
                  const SizedBox(height: 10),
                  content,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: JSSColors.textDark,
          fontSize: 12.5,
          height: 1.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildPdfCard(String title, String url) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: JSSColors.primaryMaroon.withValues(alpha: 0.4),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openPdf(context, title, url),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf,
                    size: 20,
                    color: JSSColors.primaryMaroon,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: JSSColors.primaryMaroon,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'PDF',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        url,
                        style: const TextStyle(
                          fontSize: 10,
                          color: JSSColors.textMuted,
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
                  Icons.visibility,
                  size: 18,
                  color: JSSColors.primaryMaroon,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Computer Science & Engineering',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Top Banner Card with embedded NBA Accreditation notice matching Civil Dept style
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [JSSColors.primaryMaroon, JSSColors.deepMaroon],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent),
                        ),
                        child: const Icon(Icons.computer_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Computer Science & Engg.',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block A',
                              style: TextStyle(
                                color: JSSColors.goldenAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_rounded, color: JSSColors.goldenAccent, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'UG Program - NBA Accredited (01.07.2023 to 30.06.2026)\nPrevious Accreditation: 2007-2010 & 2017-2023',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Featured Image Card (cse_img.jpeg / cse_img.jpg)
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openImageViewer(context, 'assets/images/cse_img.jpeg', 'CSE Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/cse_img.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/cse_img.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, err, st) => Container(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.computer_rounded, size: 42, color: JSSColors.primaryMaroon),
                                  SizedBox(height: 6),
                                  Text('Save image as: cse_img.jpeg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Block A • CSE Dept',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // HOD Profile Card with Photo & Details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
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
                  Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          border: Border.all(color: JSSColors.goldenAccent, width: 2),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/images/hod_cse.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.person_rounded,
                            size: 38,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Message From HOD',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Dr. Prabhudev Jagadeesh. M.P',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Professor & Head',
                              style: TextStyle(
                                color: JSSColors.textMuted,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('hodcse@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9886893897', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department of Computer Science and Engineering is dedicated for ensuring great career for its students. The excellent infrastructure and teaching faculty of the best kind of the Department ensuring quality education through Teaching Learning Process, Industry collaborations & Research projects.\n\n'
                    'We strongly encourage innovation in research, teaching and service to the profession, the local community and industry. The students are encouraged to take up challenging projects and to publish their work in various international journals. Our department has produced thousands of professionals and established a name in world wide. They have consistently excelled in the highly competitive industrial environment. Our faculty and students are constantly striving to excel and advance the state of the art in Computer Science and Engineering.”',
                    style: TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 12.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Introduction & Overview Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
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
                  Row(
                    children: const [
                      Icon(Icons.info_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Department Overview',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Established in 1997 with an objective of imparting quality education in Computer Science and Engineering, featuring a current student intake of 240.\n\n'
                    '• Supported by a team of qualified, experienced, and dedicated faculty committed to professional growth and societal contribution.\n\n'
                    '• Recognized as a VTU Research Centre, with faculty actively publishing research in national/international journals and conferences.\n\n'
                    '• Houses technical forums and student clubs including INiT (Innovation in Technology), NCrypt, and Split_Train_Test for R&D of innovative ideas.\n\n'
                    '• Students consistently secure university ranks, win prizes in co-curricular activities, and excel in competitive examinations.\n\n'
                    '• Robust placement assistance achieving ~90% placements in top companies such as Amazon, Adobe, Accenture, Wipro Technologies, and Cognizant.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.5, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Vision & Mission Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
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
                  Row(
                    children: const [
                      Icon(Icons.visibility_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Vision',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'To be a distinguished academic and research Department in the field of Computer Science and Engineering for enabling students to be highly competent professionals to meet global challenges.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      Icon(Icons.flag_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Mission',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1. Impart quality education in Computer Science and Engineering through state-of-the-art learning environment and committed faculty with research expertise.\n\n'
                    '2. Train students to become the most sought-after professionals in the field of Information Technology by providing them strong theoretical foundation with adequate practical training.\n\n'
                    '3. Provide a conducive environment for faculty and students to carry out research and innovation in collaboration with reputed research institutes and industry.\n\n'
                    '4. Inculcate human values and professional ethics among students to enable them to become good citizens and serve the society.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Department Sub-Sections & Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
              ),
            ),
            const SizedBox(height: 8),

            // 1. PROGRAM EDUCATIONAL OBJECTIVES
            _buildSectionCard(
              title: 'PROGRAM EDUCATIONAL OBJECTIVES',
              icon: Icons.track_changes_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: FixedColumnWidth(75), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PEO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Objectives :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PEO - 1', 'Graduates shall possess essential skills to adapt to emerging technologies & environment to solve real world problems.'],
                    ['PEO - 2', 'Graduates shall have required technical competency for pursuing higher studies & Research.'],
                    ['PEO - 3', 'Graduates shall have essential communication and managerial skills to become competent professionals and entrepreneurs.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 2. PROGRAM SPECIFIC OUTCOMES
            _buildSectionCard(
              title: 'PROGRAM SPECIFIC OUTCOMES',
              icon: Icons.domain_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: FixedColumnWidth(55), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Specific Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PSO-1', 'Apply the principles of Basic Engineering Science to acquire the hardware and software aspects of Computer Science.'],
                    ['PSO-2', 'Solve the real-world problems using modelling for a specific Computer system and architecture.'],
                    ['PSO-3', 'Ability to design and develop applications using various software and hardware tools.'],
                    ['PSO-4', 'Exhibit the practical competence using broad range of programming languages.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 3. PROGRAM OUTCOMES
            _buildSectionCard(
              title: 'PROGRAM OUTCOMES',
              icon: Icons.military_tech_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PO-1', 'Engineering Knowledge: Apply knowledge of mathematics, natural science, computing, engineering fundamentals and an engineering specialization as specified in WK1 to WK4 respectively to develop to the solution of complex engineering problems.'],
                    ['PO-2', 'Problem analysis: Identify, formulate, review research literature and analyze complex engineering problems reaching substantiated conclusions with consideration for sustainable development. (WK1 to WK4)'],
                    ['PO-3', 'Design/development of solutions: Design creative solutions for complex engineering problems and design/develop systems/components/processes to meet identified needs with consideration for the public health and safety, whole life cost, net zero carbon, culture, society and environment as required. (WK5)'],
                    ['PO-4', 'Conduct investigations of complex problems: Conduct investigations of complex engineering problems using research-based knowledge including design of experiments, modelling, analysis'],
                    ['PO-5', 'Engineering Tool Usage: Create, select and apply appropriate techniques, resources and modern engineering'],
                    ['PO-6', 'The Engineer and The World: Analyze and evaluate societal and environmental aspects while solving complex engineering problems for its impact on sustainability with reference to economy, health, safety, legal framework, culture and environment. (WK1, WK5, and WK7).'],
                    ['PO-7', 'Ethics: Apply ethical principles and commit to professional ethics, human values, diversity and inclusion; adhere to national'],
                    ['PO-8', 'Individual and Collaborative Team work: Function effectively as an individual, and as a member or leader in diverse/multi-disciplinary teams.'],
                    ['PO-9', 'Communication: Communicate effectively and inclusively within the engineering community and society at large, such as being able to comprehend and write effective reports and design documentation, make effective presentations considering cultural, language, and learning differences'],
                    ['PO-10', 'Project Management and Finance: Apply knowledge and understanding of engineering management principles and economic decision-making and apply these to ones own work, as a member and leader in a team, and to manage projects and in multidisciplinary environments'],
                    ['PO-11', 'Life-Long Learning: Recognise the need for, and have the preparation and ability for i) independent and life-long learning ii) adaptability to new and emerging technologies and iii) critical thinking in the broadest context of technological change. (WK8)'],
                  ].map((row) {
                    final parts = row[1].split(': ');
                    final title = parts.isNotEmpty ? parts[0] : '';
                    final desc = parts.length > 1 ? parts.sublist(1).join(': ') : row[1];
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
                              children: [
                                TextSpan(text: '$title: ', style: const TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                                TextSpan(text: desc),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 4. DEPARTMENT ADVISORY BOARD / COMMITTEE
            _buildSectionCard(
              title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
              icon: Icons.group_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('The department Academic advisory committee comprises HOD, senior faculty, external academicians, members from industry, alumni members and student members. The committee will review the academic quality and suggest improvements in the related areas.'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(2.5), 2: FlexColumnWidth(1)},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('NAME WITH DESIGNATION', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('CATEGORY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {
                          'sl': '1',
                          'name': 'Dr. P Mallu\nPrincipal,\nJSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in, Ph No: 9448234414',
                          'cat': 'Chairman'
                        },
                        {
                          'sl': '2',
                          'name': 'Dr. Prabhudev Jagadeesh M P\nProfessor & HOD Department of Computer Science and Engineering,\nJSS Academy of Technical Education, Bengaluru,\ne-mail: prabhudevjagadeeshp@jssateb.ac.in Ph No: 9886893897.',
                          'cat': 'Convener'
                        },
                        {
                          'sl': '3',
                          'name': 'Dr. Ramakanth Kumar P\nProfessor and Head, Department of Computer Science, RVCE, Bengaluru.',
                          'cat': 'External Academician'
                        },
                        {
                          'sl': '4',
                          'name': 'Mr. Sridhar Govardhan\nVice President and Head of Information Security, Large eCommerce Platform',
                          'cat': 'Industry Representative'
                        },
                        {
                          'sl': '5',
                          'name': 'Mr. Prasad K\nEngineer, Indian Air Force, Bengaluru',
                          'cat': 'Parent Representative'
                        },
                        {
                          'sl': '6',
                          'name': 'Ms. Preethi K\nDirector, Target Corporation',
                          'cat': 'Alumni Representative'
                        },
                        {
                          'sl': '7',
                          'name': 'Dr. Mallikarjuna P B\nProfessor, Department of Computer Science and Engineering,\nJSS Academy of Technical Education, Bengaluru,\ne-mail: pbmalli2020@gmail.com Ph No: 8861004385.',
                          'cat': 'Internal Academician Member'
                        },
                        {
                          'sl': '8',
                          'name': 'Mr. Shubham Pandey\n4th Year, CSE, JSS Academy of Technical Education, Bengaluru',
                          'cat': 'Student Representative'
                        },
                        {
                          'sl': '9',
                          'name': 'Ms. Kruthika G\n3rd Year, CSE, JSS Academy of Technical Education, Bengaluru',
                          'cat': 'Student Representative'
                        },
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['sl']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['name']!, style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['cat']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildTextContent(
                    'Program Assessment Committee – PAC is constituted to assess the academic process of the program.\n\n'
                    'The following are the roles of the Program Assessment Committee:\n'
                    '1. Assist in framing Course Outcomes and mapping COs to POs / PSOs.\n'
                    '2. Contribute in the Teaching Learning Process of the program.\n'
                    '3. Suggest the additional assessment techniques other than CIE.\n'
                    '4. Verify the course and program attainment process.\n'
                    '5. Verify the action plans and their attainment in each course.',
                  ),
                  const SizedBox(height: 12),
                  const Text('Program Assessment Committee Members:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(), 2: IntrinsicColumnWidth()},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Sl.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name & Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Role', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Dr. Prabhudev Jagadeesh M P', 'desig': 'Professor & Head', 'role': 'Member'},
                        {'no': '2', 'name': 'Dr. Mallikarjuna P B', 'desig': 'Professor', 'role': 'Member'},
                        {'no': '3', 'name': 'Mrs. Snehalatha N', 'desig': 'Assistant Professor', 'role': 'Convener'},
                      ].map((member) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(member['no']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text('${member['name']} (${member['desig']})', style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(member['role']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 5. INFRASTRUCTURE FACILITY
            _buildSectionCard(
              title: 'INFRASTRUCTURE FACILITY',
              icon: Icons.home_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Excellent infrastructure with state-of-the-art equipment and laboratory facilities.\n'
                    'Spacious classrooms and well-stocked library.\n'
                    'Laboratories in Machine Learning, Mobile Application Development, Computer Networks, and Programming the Web.\n'
                    'Research and Project Lab, IoX Lab (Internet on Everything).',
                  ),
                  const SizedBox(height: 12),
                  const Text('Main Laboratory Facilities:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {
                          'lab': 'Operating System Laboratory',
                          'eq': 'DELL Optiplex 7010, Dell Optiplex 3046, HP Intel(R) Core™ i5-4590, HP Laser Jet P1556 Printer, Casio XJ E21XN Projector with wireless Dongle & screen, Bullet IR camera, 10 KV UPS.'
                        },
                        {
                          'lab': 'Data Processing Laboratory',
                          'eq': 'DELL Optiplex 7010, Dell Optiplex 3046, HP Intel(R) Core™ i5-4590, HP Laser Jet P1556 Printer, Casio XJ E21XN Projector with wireless Dongle & screen, Bullet IR camera, 10 KV UPS.'
                        },
                        {
                          'lab': 'Programming Laboratory',
                          'eq': 'HP Intel(R) Core™ i5-4590, Dell Optiplex 3046, HP P1007 LaserJet printer, Casio XJ E21XN Projector with wireless Dongle & screen, Bullet IR camera, 10 KV UPS.'
                        },
                        {
                          'lab': 'Networks Laboratory',
                          'eq': 'DELL Optiplex 3046, DELL Optiplex 7010, ACER Systems, HCL Systems, Projector ceiling mount kit 6*4 feet projector screen creative 2.1 channel speaker system 15 meter VGA cable, power cable, Bullet IR camera, 10 KV UPS.'
                        },
                        {
                          'lab': 'Microprocessor & Micro Controller Laboratory',
                          'eq': 'ACER Systems, ARM Trainer Kit cortex processor with power adopter USB to serial converter, ARM 7 TDMI/LPC-2148 ARM Trainer kit, Bullet IR camera, 10 KV UPS, Logic Controller Interface, Keyboard / Display Interface, 24 Lines Digital I/O card, Dual Stepper Motor Interface, Power supply(12v,1A), Power supply model ESA PSM2, 48 Lines Digital I/O card with Timers and FRC cable, Stepper Motor Interface, 30 Mhz 2 Channel analog Oscilloscope.'
                        },
                        {
                          'lab': 'Analog & Digital Electronics Laboratory',
                          'eq': 'ADT Analog and Digital Trainer Kit, Micro Logics Digital IC Trainer, Digital IC Tester, 50 MHz 500 MS/s colour Digital Storage Oscilloscope with FFT, 3 ¾ Digital Multimeter, Function Generator, Decade Resistance Box 1ohm -1 mohm, Lab Tables, Bullet IR camera.'
                        },
                        {
                          'lab': 'Project Laboratory',
                          'eq': 'Dell OptiPlex 7060, Dell Optiplex 3046, Projector ceiling mount kit 6*4 feet projector screen creative 2.1 channel speaker system 15 meter VGA cable, power cable, Bullet IR camera, 10 KV UPS.'
                        },
                        {
                          'lab': 'Research Laboratory',
                          'eq': 'Dell OptiPlex 7060MT, Dell Optiplex 3046.'
                        },
                      ].map((item) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(item['lab']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(item['eq']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text('Additional Lab Facility:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('IoX Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Raspberry Pi 3 Model B, Pi Heat sink, Raspberry Pi charger, Patch card, 16GB memory card, Breadboard, M-M jumper, M-F jumper, F-F jumper, PCB medium, bagel, LED, resistor box, 10K pot, snapper, 9V battery, LDR, Stepper Motor, ULN 2003 driver, SG 90 servo, Ultrasonic Sensor, Pi case, HDMI cable.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text('Classroom:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 4),
                  _buildTextContent('Department has spacious classrooms with adequate seating capacity. Each classroom is provided with Computer system, LCD Projector with screen facility for Audio/Visual purpose. In addition Green glass board and Podium are provided in each classroom.'),
                  const SizedBox(height: 14),
                  const Text('Department Library:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 4),
                  _buildTextContent('The department has well maintained library with more than 350 books. The previous year’s project reports and synopsis are also made available in the department library. Laboratory Manuals, Journals / Magazines, e-journals access, hand outs, conference proceedings are made available. Library is kept open from 9:00 AM to 4:45 PM on all working days (Mon-Fri), and 9:00 AM to 1:00 PM on Saturday.'),
                  const SizedBox(height: 16),
                  const Text('Photo Gallery:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.4,
                    children: [
                      _buildGalleryItem(context, 'assets/images/os_lab.png', 'Operating System Lab'),
                      _buildGalleryItem(context, 'assets/images/data_processing_lab.png', 'Data Processing Lab'),
                      _buildGalleryItem(context, 'assets/images/programming_lab.png', 'Programming Lab'),
                      _buildGalleryItem(context, 'assets/images/networks_lab.png', 'Networks Lab'),
                      _buildGalleryItem(context, 'assets/images/analog_digital_lab.jpg', 'Analog & Digital Electronics Lab'),
                      _buildGalleryItem(context, 'assets/images/microprocessor_lab.png', 'Microprocessor & Microcontroller'),
                      _buildGalleryItem(context, 'assets/images/project_lab.png', 'Project Lab'),
                      _buildGalleryItem(context, 'assets/images/research_lab.png', 'Research Lab'),
                      _buildGalleryItem(context, 'assets/images/cse_library.png', 'Library'),
                    ],
                  ),
                ],
              ),
            ),

            // 6. TEACHING FACULTY
            _buildSectionCard(
              title: 'TEACHING FACULTY',
              icon: Icons.people_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 780),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FixedColumnWidth(125),
                      2: FixedColumnWidth(155),
                      3: FixedColumnWidth(100),
                      4: FixedColumnWidth(55),
                      5: FixedColumnWidth(70),
                      6: FixedColumnWidth(75),
                      7: FixedColumnWidth(65),
                      8: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Faculty Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Qualification\n(Specialization)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Desig.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('DOJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Assoc.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-Id', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {
                          'no': '1',
                          'name': 'Dr. Prabhudev Jagadeesh. M.P',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Image Processing)',
                          'desig': 'Professor & Head',
                          'exp': '27',
                          'doj': '01-10-2014',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Dr.Prabhudev_Jagadeesh_M.P.pdf',
                          'email': 'prabhudevjagadeeshp@jssateb.ac.in'
                        },
                        {
                          'no': '2',
                          'name': 'Dr. P.B. Mallikarjuna',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Pattern Recognition & Image Processing)',
                          'desig': 'Professor',
                          'exp': '24',
                          'doj': '31-07-2015',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB-CSE-Profile-Dr.P.B.Mallikarjuna.pdf',
                          'email': 'mallikarjunapb@jssateb.ac.in'
                        },
                        {
                          'no': '3',
                          'name': 'Dr. Manjunath. B.Talawar',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Computer Networking)',
                          'desig': 'Professor',
                          'exp': '19',
                          'doj': '09-08-2007',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Mr.Manjunath.B.Talawar.pdf',
                          'email': 'manjunathbtalawar@jssateb.ac.in'
                        },
                        {
                          'no': '4',
                          'name': 'Dr. H.K. Pradeep',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Computer Science and Engineering)',
                          'desig': 'Associate Professor',
                          'exp': '18',
                          'doj': '19-01-2012',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB-CSE-Profile-Mr.H.K.Pradeep%20new.pdf',
                          'email': 'hkpradeep@jssateb.ac.in'
                        },
                        {
                          'no': '5',
                          'name': 'Dr. Sharana Basavana Gowda',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Software Engineering, Bioinformatics)',
                          'desig': 'Associate Professor',
                          'exp': '26',
                          'doj': '15-03-2006',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Mr.Sharana_Basavana_Gowda.pdf',
                          'email': 'sharanabg@jssateb.ac.in'
                        },
                        {
                          'no': '6',
                          'name': 'Dr. Niranjan Chanabasappa Kundur',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Machine Learning, NLP)',
                          'desig': 'Associate Professor',
                          'exp': '24',
                          'doj': '06-08-2010',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Dr.%20Niranjan-C-K-Profile.pdf',
                          'email': 'niranjanckundur@jssateb.ac.in'
                        },
                        {
                          'no': '7',
                          'name': 'Dr. K.S. Rajeshwari',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Computer Network Engineering)',
                          'desig': 'Associate Professor',
                          'exp': '27',
                          'doj': '24-07-2000',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB-CSE-Profile-Mrs.K.S.Rajeshwari.pdf',
                          'email': 'ksrajeshwari@jssateb.ac.in'
                        },
                        {
                          'no': '8',
                          'name': 'Dr. Pooja.H',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Machine Learning, NLP)',
                          'desig': 'Associate Professor',
                          'exp': '20',
                          'doj': '15-06-2006',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/PH-Biodata.pdf',
                          'email': 'poojah@jssateb.ac.in'
                        },
                        {
                          'no': '9',
                          'name': 'Mrs. Snehalatha .N',
                          'qual': 'B.E, M.Tech, (Ph.D.)\n(Network Security)',
                          'desig': 'Assistant Professor',
                          'exp': '26',
                          'doj': '14-12-2000',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/NSL-Biodata-website.pdf',
                          'email': 'nsnehalatha@jssateb.ac.in'
                        },
                        {
                          'no': '10',
                          'name': 'Mrs. Bhavani .B.H',
                          'qual': 'B.E, M.Tech, (Ph.D.)\n(Cloud computing)',
                          'desig': 'Assistant Professor',
                          'exp': '22',
                          'doj': '06-12-2001',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Mrs.Bhavani.B.H..pdf',
                          'email': 'bhavanibh@jssateb.ac.in'
                        },
                        {
                          'no': '11',
                          'name': 'Ms. K.V. Shanthala',
                          'qual': 'B.E, M.Tech, (Ph.D.)\n(Computer Network Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '25',
                          'doj': '14-12-2000',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Ms.K.V.Shanthala.pdf',
                          'email': 'kvshanthala@jssateb.ac.in'
                        },
                        {
                          'no': '12',
                          'name': 'Dr. Shweta S. Kaddi',
                          'qual': 'B.E, M.Tech, Ph.D.\n(Computer Science & Engg.)',
                          'desig': 'Assistant Professor',
                          'exp': '19',
                          'doj': '13-01-2012',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB-CSE-Profile-Mrs.Shweta.S.kaddi.%202024.pdf',
                          'email': 'swethaskaddi@jssateb.ac.in'
                        },
                        {
                          'no': '13',
                          'name': 'Mrs. Rashmi . B.N',
                          'qual': 'B.E, M.Tech\n(Software Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '12',
                          'doj': '10-09-2014',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Mrs.Rashmi_BN_.pdf',
                          'email': 'rashmibn@jssateb.ac.in'
                        },
                        {
                          'no': '14',
                          'name': 'Mrs. Ranjitha S R',
                          'qual': 'B.E, M.Tech\n(Software Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '6',
                          'doj': '09-09-2019',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Mrs.Ranjitha_SR.pdf',
                          'email': 'ranjithasr@jssateb.ac.in'
                        },
                        {
                          'no': '15',
                          'name': 'Mrs. Shruti Tavaragundi',
                          'qual': 'B.E, M.E',
                          'desig': 'Assistant Professor',
                          'exp': '03',
                          'doj': '15-04-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/Shruti%20Tavaragundi_profile_website.pdf',
                          'email': 'shrutitavaragundi@jssateb.ac.in'
                        },
                        {
                          'no': '16',
                          'name': 'Mrs. Likhitha S',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '02',
                          'doj': '28-08-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/Likhitha%20S_Faculty%20Profile.pdf',
                          'email': 'likhithas@jssateb.ac.in'
                        },
                        {
                          'no': '17',
                          'name': 'Ms. Sandhiya B',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '01',
                          'doj': '01-09-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/SB_CSE_Biodata_Website.pdf',
                          'email': 'sandhiyab@jssateb.ac.in'
                        },
                        {
                          'no': '18',
                          'name': 'Mrs. Vaishali Bagewadikar',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '08',
                          'doj': '03-09-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/VB-Biodata-website.pdf',
                          'email': 'Vaishalivb@jssateb.ac.in'
                        },
                        {
                          'no': '19',
                          'name': 'Mrs. Deepika M S',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '01',
                          'doj': '13-11-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/DMS_Biodata_website.pdf',
                          'email': 'deepikams@jssateb.ac.in'
                        },
                        {
                          'no': '20',
                          'name': 'Ms. Neha M Jain',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '01',
                          'doj': '03-12-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/NMJ_Profile.pdf',
                          'email': 'nehamjain@jssateb.ac.in'
                        },
                        {
                          'no': '21',
                          'name': 'Mrs. M R Thejaswini',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '01',
                          'doj': '03-04-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/MRT_Biodata.pdf',
                          'email': 'thejaswinimr@jssateb.ac.in'
                        },
                        {
                          'no': '22',
                          'name': 'Mrs. R Subhashini',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '0.5',
                          'doj': '22-04-2026',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/RS_Biodata.pdf',
                          'email': 'subhashinir@jssateb.ac.in'
                        },
                        {
                          'no': '23',
                          'name': 'Mrs. Malini B K',
                          'qual': 'B.E, M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '0',
                          'doj': '26-11-2026',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Malini%20B%20K%20Faculty%20Profile.pdf',
                          'email': 'malinibk@jssateb.ac.in'
                        },
                      ].map((fac) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['no']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['name']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['qual']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['desig']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['exp']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['doj']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['assoc']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                              child: InkWell(
                                onTap: () => _openPdf(context, '${fac['name']} Profile', fac['pdf']!),
                                child: const Text(
                                  'Click Here',
                                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['email']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 7. TECHNICAL STAFF
            _buildSectionCard(
              title: 'TECHNICAL STAFF',
              icon: Icons.support_agent_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 700),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FlexColumnWidth(1.6),
                      2: FlexColumnWidth(1.1),
                      3: FlexColumnWidth(1.3),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1.8),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Mr. H B Gangadhara Swamy', 'qual': 'B.E, M.E', 'desig': 'Senior System Analyst', 'exp': '18', 'email': 'gangadharaswamyhb@jssateb.ac.in'},
                        {'no': '2', 'name': 'Mr. Santosh T E', 'qual': 'DCS, B.Sc. (IT)', 'desig': 'Instructor', 'exp': '18', 'email': 'santoshte@jssateb.ac.in'},
                        {'no': '3', 'name': 'Mr. Ashwin Kumar', 'qual': 'ITI, B.Sc. (IT)', 'desig': 'Instructor', 'exp': '19', 'email': 'ashweenkumar@jssateb.ac.in'},
                        {'no': '4', 'name': 'Mrs Pavithra M S', 'qual': 'DCS', 'desig': 'Instructor', 'exp': '11', 'email': 'pavithrams@jssateb.ac.in'},
                        {'no': '5', 'name': 'Mr. Ananda B', 'qual': 'B.E', 'desig': 'Instructor', 'exp': '10.6', 'email': 'anandab@jssateb.ac.in'},
                        {'no': '6', 'name': 'Mr. Chennabasappa S', 'qual': 'DEC', 'desig': 'Instructor', 'exp': '10.6', 'email': 'chennabasappa@jssateb.ac.in'},
                        {'no': '7', 'name': 'Mrs. Vidya A V', 'qual': 'DCS', 'desig': 'Instructor', 'exp': '8', 'email': 'vidyaav@jssateb.ac.in'},
                        {'no': '8', 'name': 'Mr. Thara B N', 'qual': 'B.E', 'desig': 'Instructor', 'exp': '8.4', 'email': 'tharabn@jssateb.ac.in'},
                        {'no': '9', 'name': 'Mr. Mahesh H P', 'qual': 'DCS', 'desig': 'Instructor', 'exp': '15', 'email': 'maheshhp@jssateb.ac.in'},
                        {'no': '10', 'name': 'Mr. Sunil B', 'qual': 'DEC', 'desig': 'Instructor', 'exp': '10', 'email': 'sunilb@jssateb.ac.in'},
                        {'no': '11', 'name': 'Mrs. Mahalakshmi R N', 'qual': 'MSC', 'desig': 'Instructor', 'exp': '0.1', 'email': 'mahalaksmirn@jssateb.ac.in'},
                      ].map((tech) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(tech['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(tech['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 8. SUPPORTING STAFF
            _buildSectionCard(
              title: 'SUPPORTING STAFF',
              icon: Icons.badge_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 700),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FlexColumnWidth(1.6),
                      2: FlexColumnWidth(1.1),
                      3: FlexColumnWidth(1.3),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1.8),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Mr. Dileep Kumar', 'qual': 'Diploma', 'desig': 'Lab Helper', 'exp': '10', 'email': 'dileepkumar@jssateb.ac.in'},
                        {'no': '2', 'name': 'Mr. Vinay M S', 'qual': 'ITI', 'desig': 'Lab Helper', 'exp': '14', 'email': 'vinayms@jssateb.ac.in'},
                        {'no': '3', 'name': 'Mr. B.Basava Rajendra Prasad', 'qual': 'ITI', 'desig': 'Attender', 'exp': '28', 'email': 'brajendraprasad@jssateb.ac.in'},
                      ].map((supp) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(supp['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(supp['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 9. FDPs / CONFERENCES / WORKSHOPS ORGANIZED
            _buildSectionCard(
              title: 'FDPS / CONFERENCES / WORKSHOPS ORGANIZED',
              icon: Icons.event_note_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('FDPs/Conferences/Workshops organized', 'https://jssateb.ac.in/assets/CSE_Fundedprojects%20and%20FDP\'s%202024.pdf'),
                ],
              ),
            ),

            // 10. DEPARTMENT FORUM (ANVESHAN) - Professionally styled with distinct headings & bold maroon accents
            _buildSectionCard(
              title: 'DEPARTMENT FORUM',
              icon: Icons.forum_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Student Forum “ANVESHAN”',
                          style: TextStyle(
                            color: JSSColors.primaryMaroon,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'The Department of Computer Science and Engineering started the student forum “ANVESHAN” on 4.11.2016. The objective of the forum is to provide a common platform for the students to exchange ideas and information on curriculum, employment, higher educational opportunities and emerging trends in technology. The name “ANVESHAN” stands for Explore, Discover and Disquisition.',
                          style: TextStyle(
                            color: JSSColors.textDark,
                            fontSize: 12.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Scope & Objectives:',
                          style: TextStyle(
                            color: JSSColors.primaryMaroon,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'The forum provides opportunity to discover hidden talents of students. The forum also gives a platform to exhibit technical skill, presentation skill, and communication skill by organizing various events for students in the technical field.',
                          style: TextStyle(
                            color: JSSColors.textDark,
                            fontSize: 12.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Department Forum Anveshan Activities', 'https://jssateb.ac.in/assets/CSE_DEPT_Forum_ANVESHAN.pdf'),
                ],
              ),
            ),

            // 11. RESEARCH INITIATIVES
            _buildSectionCard(
              title: 'RESEARCH INITIATIVES',
              icon: Icons.biotech_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'VTU Research Centre in the Department of Computer Science and Engineering was started in the year 2015, with provision for Ph.D. (Full Time / Part Time). Since then the research facility is available for research scholars to carry out research in their specific area.\n\n'
                    'Students and research scholars are encouraged to take up research in various domains like Image Processing, Machine Learning, Pattern Recognition, Data Mining, Deep Learning, Cloud Computing, Fog and Edge Computing. Five faculty members are guiding Ph.D. students in various fields. Open Seminars for Research Scholars will be conducted at regular intervals to assess their Research progress.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Research Initiatives', 'https://jssateb.ac.in/assets/Research-inititiative-CSE-dept..pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('MoU Details', 'https://jssateb.ac.in/assets/CSE_MoUs.pdf'),
                ],
              ),
            ),

            // 12. PLACEMENTS
            _buildSectionCard(
              title: 'PLACEMENTS',
              icon: Icons.work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'The department has excellent placement and around 80% of students are placed in reputed companies with an average package of 6 lakhs.',
                  ),
                  const SizedBox(height: 12),
                  const Text('Placement Statistics (Year Wise):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.8),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1),
                      4: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Particulars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('2022-23', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2021-22', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2020-21', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2019-20', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                        ],
                      ),
                      ...[
                        ['No of students', '207', '208', '141', '128'],
                        ['No of students placed', '135', '158', '104', '95'],
                        ['Higher studies', '07', '05', '05', '09'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Placement Details (Year Wise)', 'https://jssateb.ac.in/assets/CSE_Placements.pdf'),
                ],
              ),
            ),

            // 13. EXTRA-CURRICULAR ACTIVITIES
            _buildSectionCard(
              title: 'EXTRA-CURRICULAR ACTIVITIES',
              icon: Icons.sports_esports_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Students of CSE department have excelled in Extra-curricular activities that are conducted in the department and students have participated and won prizes in many inter-college and university levels.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Extra-Curricular Activities List', 'https://jssateb.ac.in/assets/CSE_Extra_curricular_activites.pdf'),
                ],
              ),
            ),

            // 14. EVENTS AND SEMINARS / WORKSHOPS
            _buildSectionCard(
              title: 'EVENTS AND SEMINARS / WORKSHOPS',
              icon: Icons.calendar_today_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'The department conducts co-curricular activities like student development programs, workshops, seminars, Hackathon to support the curriculum delivery. These events will give exposure in current computer science topics & technologies and help the students to develop interpersonal, communication, team building & leadership and societal skills.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Events & Seminars / Workshops', 'https://jssateb.ac.in/assets/images/cs/cse/CSE_EVENTS_AND_SEMINARS_WORKSHOPS.pdf'),
                ],
              ),
            ),

            // 15. INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING
            _buildSectionCard(
              title: 'INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING',
              icon: Icons.lightbulb_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'In addition to the chalk and board method of teaching the faculty adopt various methods of teaching such as flipped classroom, on site teaching, case study demonstration, seminar assignments, National Programme on Technology Enhanced Learning (NPTEL) video class room, demonstration through working models and flip grid assignment.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Innovations in TLP (2022-23)', 'https://jssateb.ac.in/assets/CSE-2022-23_Innovative%20Teaching%20Methods.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Innovations in TLP (2021-22)', 'https://jssateb.ac.in/assets/CSE-2021-22%20Innovative%20Teaching%20Methods.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Innovations in TLP (2020-21)', 'https://jssateb.ac.in/assets/CSE-2020-21%20Innovative%20Teaching%20Methods.pdf'),
                ],
              ),
            ),

            // 16. DISTINGUISHED ALUMNI
            _buildSectionCard(
              title: 'DISTINGUISHED ALUMNI',
              icon: Icons.school_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Department of CSE has alumni of 3000+ and are working by contributing remarkably in professional, entrepreneurial and research segments. They are helping the students by providing technical assistance, training, technical talks, internships and placements.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Alumni Details', 'https://jssateb.ac.in/assets/Alumni-Details-CSE-DEPARTMENT-JSSATEB.pdf'),
                ],
              ),
            ),

            // 17. CONTENT BEYOND SYLLABUS & GAP COVERED
            _buildSectionCard(
              title: 'CONTENT BEYOND SYLLABUS & GAP COVERED',
              icon: Icons.library_add_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Content Beyond Syllabus & Gap Covered', 'https://jssateb.ac.in/assets/CSE-GAP%20Analysis.pdf'),
                ],
              ),
            ),

            // 18. PUBLICATIONS
            _buildSectionCard(
              title: 'PUBLICATIONS',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Faculty and research scholars undertake research work in the area of Machine Learning, Image Processing, Artificial Intelligence, Computer Networks and Security. Scholars are publishing Articles in reputed Journals / Conferences.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/CSE-Department--Publications%202024.pdf'),
                ],
              ),
            ),

            // 19. DEPARTMENT NEWSLETTERS
            _buildSectionCard(
              title: 'DEPARTMENT NEWSLETTERS',
              icon: Icons.newspaper_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('News Letter November 2024 Issue (Vol. 8 / Issue 2)', 'https://jssateb.ac.in/assets/Final%20CSE-newsletter%20vol8-Issue2_oct%20(3).pdf'),
                ],
              ),
            ),

            // 20. ADDITIONAL DETAILS (With Consultancy Details PDF included)
            _buildSectionCard(
              title: 'ADDITIONAL DETAILS',
              icon: Icons.verified_user_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Consultancy Details', 'https://jssateb.ac.in/assets/CSE_Consultancy.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Funded projects and FDP’s', 'https://jssateb.ac.in/assets/CSE-Fundedprojects-and-FDP\'s.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Patents filed, published, granted', 'https://jssateb.ac.in/assets/CSE-Patents-Website.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Achievements Staff and Students Details', 'https://jssateb.ac.in/assets/Achievements-staff-and-students-CSE-DEPARTMENT-JSSATEB.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Students Internship Details', 'https://jssateb.ac.in/assets/CSE_Internship%202025.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Memberships and Professional Activities Details', 'https://jssateb.ac.in/assets/Memberships-and-Professional-Activities-JSSATEB.pdf'),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildGalleryItem(BuildContext context, String assetPath, String caption) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openImageViewer(context, assetPath, caption),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
                    child: const Center(
                      child: Icon(Icons.image_rounded, size: 32, color: JSSColors.primaryMaroon),
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                color: JSSColors.primaryMaroon,
                child: Text(
                  caption,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
