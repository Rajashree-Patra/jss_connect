import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ArtificialIntelligenceDepartmentScreen extends StatefulWidget {
  const ArtificialIntelligenceDepartmentScreen({super.key});

  @override
  State<ArtificialIntelligenceDepartmentScreen> createState() => _ArtificialIntelligenceDepartmentScreenState();
}

class _ArtificialIntelligenceDepartmentScreenState extends State<ArtificialIntelligenceDepartmentScreen> {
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
          'CSE (Artificial Intelligence & ML)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 15,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Top Banner Card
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
                        child: const Icon(Icons.psychology_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Artificial Intelligence & ML',
                              style: TextStyle(
                                fontSize: 18,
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
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Featured Image Card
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
                  onTap: () => _openImageViewer(context, 'assets/images/aiml_img.jpeg', 'AI & ML Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/aiml_img.jpeg',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/aiml_img.jpg',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (context, err1, st1) => Image.asset(
                            'assets/images/cse_img.jpeg',
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                            errorBuilder: (context, err, st) => Container(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.psychology_rounded, size: 42, color: JSSColors.primaryMaroon),
                                    SizedBox(height: 6),
                                    Text('Save image as: aiml_img.jpeg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
                                  ],
                                ),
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
                            'Block A • AI & ML',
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

            // HOD Profile Card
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
                        width: 74,
                        height: 74,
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
                          'assets/images/hod_aiml.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_cse.jpg',
                            fit: BoxFit.cover,
                            alignment: const Alignment(0.0, -0.4),
                            errorBuilder: (context, err, st) => const Icon(
                              Icons.person_rounded,
                              size: 38,
                              color: JSSColors.primaryMaroon,
                            ),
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
                              'Dr. Anil B C',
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
                            Text('hodaiml@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9886519295', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“A major goal of the Department is to provide students with hands-on training, project-based classes, research projects and internships that can be integrated into interdisciplinary teams in order to invent the future. Among the many demands of the IT industry, the curriculum at the Department of AI&ML is meticulously planned and continuously updated by university.\n\n'
                    'In this era of technology, exposure to real world problems is a must, and every student is provided with an environment which shapes them into a confident individual with the necessary skills to fit into any role in the industrial world.”',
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

            // Department Overview Card (Bulleted points)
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
                    '• Established in 2021 with an initial intake of 60, currently expanded to 120 in Bachelor of Engineering (B.E) Artificial Intelligence and Machine Learning.\n\n'
                    '• Emerged in response to huge industry demand and the need to address real-world applications and research problems in the rapidly evolving AI & ML field.\n\n'
                    '• Supported by expert faculty with rich teaching and research experience in AI, ML, Deep Learning, and Data Science.\n\n'
                    '• Active pursuit of funded projects, patents, and publications in AI & ML domains with regular workshops, seminars, and conferences.\n\n'
                    '• Collaboration with industry experts for curriculum development, guest lectures, student training, and MoUs for internships and project works.\n\n'
                    '• Strong outcome-based education supported by individual mentoring for professional guidance, career advancement, and all-round student development.',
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
                        'VISION',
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
                    'To emerge as center of academic and research excellence by producing graduates to lead the Artificial Intelligence-driven technological revolution.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      Icon(Icons.flag_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'MISSION',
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
                    '1. Impart quality education in Artificial Intelligence & Machine Learning through state-of-the-art learning environment.\n\n'
                    '2. To build a vibrant community of faculty and students equipped with interdisciplinary Artificial Intelligence & Machine Learning knowledge and skills to solve real industry specific problems.\n\n'
                    '3. To facilitate socially responsive research and innovation center to serve the needs of society.',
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
                    ['PEO-1', 'Graduates shall possess vital skills to familiarize to emergent technologies & environment to solve tangible world problems.'],
                    ['PEO-2', 'Graduates shall have the ability to carry out research in the advanced areas of AI & ML and address the needs of the society.'],
                    ['PEO-3', 'Graduates shall have essential managerial skills to become competent professionals and entrepreneurs.'],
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
                    ['PSO-1', 'Apply the ideologies of Basic Engineering Science to gain the hardware and software features of Computer Science.'],
                    ['PSO-2', 'Ability to design and develop AIML applications using numerous software and hardware tools.'],
                    ['PSO-3', 'Exhibit the real-world competence using extensive range of programming languages.'],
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

            // 4. ABOUT AI & ML
            _buildSectionCard(
              title: 'ABOUT AI & ML',
              icon: Icons.info_rounded,
              content: _buildTextContent(
                'Artificial Intelligence (AI) and its applications have brought enormous changes to our lives. AI attempts to bring in intelligence into machines artificially by mimicking the human intelligence. AI refers to machines and solutions that imitate "cognitive" functions that humans associate with the human mind, such as "learning" and "problem solving".\n\n'
                'Machine learning (ML) is the study of computer algorithms that improve through experience and by the use of data. It is seen as a part of artificial intelligence which tries to build self-learning ability into the machines. It is about machines improving from data, knowledge, experience, and interaction.\n\n'
                'AI & ML is an upcoming field in the area of computer science that is rapidly expanding its boundaries to variety of fields like manufacturing, agriculture, healthcare, data security, entertainment, education, gaming, finance, social media, autonomous transportation, robotics, e-commerce, natural language processing and many more.',
              ),
            ),

            // 5. WHY AI & ML PROGRAM?
            _buildSectionCard(
              title: 'WHY AI & ML PROGRAM?',
              icon: Icons.help_rounded,
              content: _buildTextContent(
                'As the requirement for technology and its problem-solving abilities continues to grow, more companies have recognized the need to adopt AI and ML algorithms to create smarter, more personalized and insightful solutions. Every impactful technology company now has an Artificial Intelligence team in place. These companies are investing billions to build intelligent systems. Companies such as Google, Facebook, and Amazon are not just employing AI, but have made it a central part of their core intellectual property.\n\n'
                'Machine learning and deep learning will create a new set of jobs in the coming years. An undergraduate degree in this discipline would make the graduates industry-relevant and also enable them for higher studies, research and entrepreneurship in the most sought-after AI and ML field.\n\n'
                'This program provides cutting-edge mathematical foundations, programming skills and AI tools & techniques required to create smart solutions to drive innovation across all spheres.\n\n'
                'Through this program, Graduates are equipped with the knowledge and skills of computer science & engineering and advanced technologies of AI & ML and are in a favorable position to be part of the AI-driven technological revolution to create meaningful change and measurable impact for businesses and society.',
              ),
            ),

            // 6. TEACHING FACULTY (9 members)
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
                          'name': 'Dr. ANIL B.C',
                          'qual': 'B.E., M.Tech., Ph.D.\n(Image Processing/Big Data/Machine Learning)',
                          'desig': 'Professor & Head',
                          'exp': '13.6',
                          'doj': '13-02-2013',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Profile-Dr-ANIL-B-C.pdf',
                          'email': 'hodaiml@jssateb.ac.in'
                        },
                        {
                          'no': '2',
                          'name': 'Dr. ABHILASH. C.B',
                          'qual': 'B.E, M.Tech, Ph.D.\n(AI and ML)',
                          'desig': 'Professor',
                          'exp': '13',
                          'doj': '14-12-2013',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/cs/profiles/JSSATEB-CSE-Profile-Abhilash.pdf',
                          'email': 'abhilashcb@jssateb.ac.in'
                        },
                        {
                          'no': '3',
                          'name': 'Ms. SNEHA Y.S',
                          'qual': 'B.E., M.Tech (Ph.D)',
                          'desig': 'Assistant Professor',
                          'exp': '1',
                          'doj': '23-05-2024',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Sneha%20Y%20S_Profile.pdf',
                          'email': 'yssneha@jssateb.ac.in'
                        },
                        {
                          'no': '4',
                          'name': 'Mrs. GEETHANJALI C.M',
                          'qual': 'B.E., M.Tech (Ph.D)',
                          'desig': 'Assistant Professor',
                          'exp': '2',
                          'doj': '07-10-2024',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Profile_GCM_Jssateb.pdf',
                          'email': 'geethanjalicm@jssateb.ac.in'
                        },
                        {
                          'no': '5',
                          'name': 'Ms. PRIYANKA. S',
                          'qual': 'B.E., M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '0',
                          'doj': '13-09-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Profile_Priyanka_S%20(2).pdf',
                          'email': 'priyankas@jssateb.ac.in'
                        },
                        {
                          'no': '6',
                          'name': 'Mr. MANJUNATH S.R',
                          'qual': 'B.E., M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '10',
                          'doj': '10-12-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Manju-1%20(1).pdf',
                          'email': 'manjunathsr@jssateb.ac.in'
                        },
                        {
                          'no': '7',
                          'name': 'Mr. CHANNAPPA GOWDA D.V',
                          'qual': 'B.E., M.Tech (Ph.D)',
                          'desig': 'Assistant Professor',
                          'exp': '12',
                          'doj': '15-12-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Channappa%20Gowda%20D%20V_Profile.pdf',
                          'email': 'channappagowdadv@jssateb.ac.in'
                        },
                        {
                          'no': '8',
                          'name': 'Ms. GAGANA G.R NAYAKA',
                          'qual': 'B.E., M.Tech',
                          'desig': 'Assistant Professor',
                          'exp': '1.5',
                          'doj': '12-01-2026',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Profile_Gagana%20G%20R%20(1).pdf',
                          'email': 'gaganagr@jssateb.ac.in'
                        },
                        {
                          'no': '9',
                          'name': 'Mrs. B GAYATHRI KAMATH',
                          'qual': 'B.E., M.Tech., (Ph.D)',
                          'desig': 'Assistant Professor',
                          'exp': '16',
                          'doj': '01-12-2023',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Gayathri-K1.pdf',
                          'email': 'gayathrikamath@jssateb.ac.in'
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

            // 7. TECHNICAL STAFF (5 members)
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
                        {'no': '1', 'name': 'Mr. Manuraj L', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '9', 'email': 'manurajl@jssateb.ac.in'},
                        {'no': '2', 'name': 'Mrs. Pooja M', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '5', 'email': 'poojam@jssateb.ac.in'},
                        {'no': '3', 'name': 'Mr. Shreyas A K', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '6', 'email': 'shreyasak@jssateb.ac.in'},
                        {'no': '4', 'name': 'Mr. MahadevaPrasad H P', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '8', 'email': 'mahadevaprasadhp@jssateb.ac.in'},
                        {'no': '5', 'name': 'Mr. Nagendra Swamy M', 'qual': 'Bsc., IT(MCA)', 'desig': 'Instructor', 'exp': '15.5', 'email': 'nagendraswamym@jssateb.ac.in'},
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

            // 8. SUPPORTING STAFF (1 member)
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
                        {'no': '1', 'name': 'Mr. Veerabhadraswamy. R', 'qual': 'ITI', 'desig': 'Lab Helper', 'exp': '10', 'email': 'rveerabhadraswamy@jssateb.ac.in'},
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

            // 9. CAREER OPPORTUNITIES
            _buildSectionCard(
              title: 'CAREER OPPORTUNITIES',
              icon: Icons.work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'AI and ML are important drivers of digital transformation and have created plethora of job opportunities. There is a huge demand for skilled engineers trained in these technologies. AI & ML has created several roles like AI developer, Data Engineer, Data Analysts, Data scientist, Automation and Optimization Engineer, Natural Language Processing Scientist, Game developer, Robotics Engineer, Computer vision Engineer, Research Scientist, Machine Learning developer, Data warehouse engineer, AI Consultant, Machine Learning Architect etc.\n\n'
                    'The program equips students for careers in corporate sector, R & D and government organizations in various computer science & engineering jobs and AI & ML jobs in particular. Further through various initiatives students will be encouraged for higher education and research.',
                  ),
                ],
              ),
            ),

            // 10. MAJOR COMPANIES RECRUITING AI & ML ENGINEERS
            _buildSectionCard(
              title: 'MAJOR COMPANIES RECRUITING AI & ML ENGINEERS',
              icon: Icons.business_rounded,
              content: _buildTextContent(
                'Adobe, Amazon, IBM, Accenture, Flipkart, Cognizant, Wipro, Mindtree, TCS, Bosch, Infosys, Onedirect, avenseus, Huawei, Licious, HSBC, Unisys, HCL, Mphasis',
              ),
            ),

            // 11. COMPANIES OFFERING INTERNSHIPS WITH STIPEND
            _buildSectionCard(
              title: 'COMPANIES OFFERING INTERNSHIPS WITH STIPEND',
              icon: Icons.card_travel_rounded,
              content: _buildTextContent(
                'Samsung, Intel, Cognizant, Onedirect, AOL, Betsol, Textron, Prnston, Credator, Advanced systems Pvt. Ltd, Headspin, Evertz, mUni Campus',
              ),
            ),

            // 12. PROGRAM CURRICULUM
            _buildSectionCard(
              title: 'PROGRAM CURRICULUM',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'The four year B.E program in Artificial Intelligence and Machine learning comprises fundamentals of computer science courses along with necessary courses pertaining to AI and ML. This course helps to gain primary knowledge and skills in mathematics and core computer science courses like computer architectures, data structures and algorithms, operating systems, programming languages like Java and Python, Database technologies, communication networks. Students are imparted with basic and advanced courses related to AI & ML like principles of AI, advanced machine learning, digital image processing, neural networks and deep learning. Apart from the core courses, Students get to exposure to learn advanced and multidisciplinary courses relevant to AI & ML like computer vision, natural language processing, Internet of Things, Robotic process automation etc. The program includes good number of practical courses, mini and major projects and Internships.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('AI & ML Scheme and Syllabus', 'https://jssateb.ac.in/assets/images/aiml%20Syllabus.pdf'),
                ],
              ),
            ),

            // 13. INDUSTRY COLLABORATION FOR THE PROGRAM
            _buildSectionCard(
              title: 'INDUSTRY COLLABORATION FOR THE PROGRAM',
              icon: Icons.handshake_rounded,
              content: _buildTextContent(
                '• M/s. Wipro\n'
                '• M/s. Honeywell\n'
                '• M/s. Intel\n'
                '• M/s. Qualitas Technologies Pvt. Ltd.\n'
                '• M/s. Tequed Labs Pvt. Ltd.',
              ),
            ),

            // 14. INFRASTRUCTURE AND FACILITIES
            _buildSectionCard(
              title: 'INFRASTRUCTURE AND FACILITIES',
              icon: Icons.home_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'State-of-the-art AI & ML computing labs equipped with high-performance GPU workstations, smart classrooms, and a well-stocked departmental library.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Infrastructure and Facilities Details', 'https://jssateb.ac.in/assets/CSE%20(AI%20&%20ML)%20-Dept.Facilities.pdf'),
                ],
              ),
            ),

            // 15. PLACEMENT
            _buildSectionCard(
              title: 'PLACEMENT',
              icon: Icons.trending_up_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Placement Statistics (2024-25):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Particulars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('2024-25', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                        ],
                      ),
                      ...[
                        ['No of students', '69'],
                        ['No of students placed', '40'],
                        ['Higher studies', '05'],
                        ['Internship', '08'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 16. ADDITIONAL DETAILS (Only keeping the last 2 PDF cards as requested)
            _buildSectionCard(
              title: 'ADDITIONAL DETAILS',
              icon: Icons.verified_user_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Extra curricular Activities', 'https://jssateb.ac.in/assets/List%20of%20Co%20&%20Extra%20curricular%20%20Activities1.pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Events CSE (AI&ML)', 'https://jssateb.ac.in/assets/event.pdf'),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
