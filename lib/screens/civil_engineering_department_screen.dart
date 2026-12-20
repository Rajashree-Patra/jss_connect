import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class CivilEngineeringDepartmentScreen extends StatefulWidget {
  const CivilEngineeringDepartmentScreen({super.key});

  @override
  State<CivilEngineeringDepartmentScreen> createState() => _CivilEngineeringDepartmentScreenState();
}

class _CivilEngineeringDepartmentScreenState extends State<CivilEngineeringDepartmentScreen> {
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
            padding: const EdgeInsets.all(14),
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
                                fontSize: 13.5,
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
                          fontSize: 10.5,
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
          'Civil Engineering Department',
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
                        child: const Icon(Icons.apartment_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Civil Engineering',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Established 2009',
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
                            'UG Program - NBA Accredited (01.07.2020 to 30.06.2023)\nPrevious Accreditation: 2017 for 03 years',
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
            const SizedBox(height: 20),

            // Department Featured Image Card (civilimg)
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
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
                  onTap: () => _openImageViewer(context, 'assets/images/civilimg.jpg', 'Civil Engineering Department'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/civilimg.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.apartment_rounded, size: 48, color: JSSColors.primaryMaroon),
                                SizedBox(height: 6),
                                Text('Save image as: civilimg.jpg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
                              ],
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
                            'Department Glimpse',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // HOD Profile Card with Photo & Details
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(18),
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
                        width: 75,
                        height: 75,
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
                          'assets/images/hod_civil.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.person_rounded,
                            size: 42,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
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
                              'Dr. SANJAY SHEKAR N C',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Associate Professor & Head',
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
                  const SizedBox(height: 14),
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
                        Row(
                          children: const [
                            Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('hodciv@jssateb.ac.in', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9535274064', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    '“Civil Engineering is a professional engineering discipline that deals with the design, construction, and maintenance of the physical and naturally built environment, including public works such as roads, bridges, canals, dams, airports, sewerage systems, pipelines, structural components of buildings, and railways.\n\n'
                    'At our Department, students are encouraged to participate in various technical and co-curricular activities, guiding them to publish their project work in reputed journals. Regular industrial visits, model-making competitions, and innovative mini-projects organized by the department help students learn more practically and contribute significantly to society.”',
                    style: TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 13,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Introduction & Overview Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(18),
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
                    '• Established in 2009 with a current intake of 60 students, dedicated to producing responsible, technically qualified professionals with ethical and human values.\n\n'
                    '• Supported by a team of highly qualified, experienced, and dedicated faculty members (including 6 Ph.D. holders and researchers).\n\n'
                    '• Active professional body memberships with Indian Concrete Institute (ICI), ACCE (I), Builders Association of India (BAI), and KPCEASC.\n\n'
                    '• Strong industry tie-ups with 25+ core civil engineering companies offering student internships, placements, webinars, and technical workshops.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 13, height: 1.5, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Vision & Mission Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(18),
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
                    'To produce responsible, technically qualified professionals with ethical and human values by providing excellent teaching-learning and research.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 13, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 18),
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
                    '1. Impart fundamental technical knowledge through learner-centric teaching methodology.\n\n'
                    '2. Empower student and faculty by involving in co-scholastic and research activities.\n\n'
                    '3. Equip students to face socio-technical challenges with ethical and human values.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 13, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Department Sub-Sections & Details',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
              ),
            ),
            const SizedBox(height: 10),

            // 1. Program Educational Objectives
            _buildSectionCard(
              title: 'PROGRAM EDUCATIONAL OBJECTIVES',
              icon: Icons.track_changes_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PEO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PEO - 1', 'Apply the knowledge of science and technology to achieve sustainability in construction.'],
                    ['PEO - 2', 'Able to plan, analyze, design, execute and manage civil engineering works.'],
                    ['PEO - 3', 'Involve in research and professional consultancy with ethical and societal responsibilities.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 2. Program Specific Outcomes
            _buildSectionCard(
              title: 'PROGRAM SPECIFIC OUTCOMES',
              icon: Icons.gps_fixed_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Engineering Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PSO - 1', 'Impart practical knowledge in planning, analysis, design and construction management.'],
                    ['PSO - 2', 'Function as a professional engineer and contribute towards betterment of the society.'],
                    ['PSO - 3', 'Function as an individual or in a team to find solutions for civil engineering problems of multi-disciplinary nature in the context of environmental and sustainable development.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 3. Program Outcomes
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
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Outcomes Statement', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PO-1', 'Engineering Knowledge', 'Apply knowledge of mathematics, natural science, computing, engineering fundamentals and an engineering specialization to develop solutions for complex engineering problems.'],
                    ['PO-2', 'Problem Analysis', 'Identify, formulate, review research literature and analyze complex engineering problems reaching substantiated conclusions with consideration for sustainable development.'],
                    ['PO-3', 'Design/Development of Solutions', 'Design creative solutions for complex engineering problems and design/develop systems/components/processes to meet identified needs with consideration for public health, safety, whole life cost, net zero carbon, culture, society, and environment.'],
                    ['PO-4', 'Conduct Investigations of Complex Problems', 'Conduct investigations of complex engineering problems using research-based knowledge including design of experiments, modelling, and analysis.'],
                    ['PO-5', 'Engineering Tool Usage', 'Create, select and apply appropriate techniques, resources, and modern engineering and IT tools.'],
                    ['PO-6', 'The Engineer and The World', 'Analyze and evaluate societal and environmental aspects while solving complex engineering problems for its impact on sustainability.'],
                    ['PO-7', 'Ethics', 'Apply ethical principles and commit to professional ethics, human values, diversity, and inclusion.'],
                    ['PO-8', 'Individual and Collaborative Teamwork', 'Function effectively as an individual, and as a member or leader in diverse/multi-disciplinary teams.'],
                    ['PO-9', 'Communication', 'Communicate effectively and inclusively within the engineering community and society at large.'],
                    ['PO-10', 'Project Management and Finance', 'Apply knowledge and understanding of engineering management principles and economic decision-making.'],
                    ['PO-11', 'Life-Long Learning', 'Recognize the need for, and have the preparation and ability to engage in independent and lifelong learning.'],
                  ].map((row) {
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
                                TextSpan(text: '${row[1]}: ', style: const TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                                TextSpan(text: row[2]),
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

            // 4. Department Advisory Board / Committee
            _buildSectionCard(
              title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
              icon: Icons.group_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('The Department Advisory Board comprises the Principal, HOD, faculty, academia, industry leaders, alumni, and student representatives. The committee actively reviews and suggests improvements in academic areas, placements, consultancy, research, and industry collaboration.'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(40), 1: FlexColumnWidth(), 2: IntrinsicColumnWidth()},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Sl.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name & Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Category', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {'sl': '1', 'name': 'Dr. P Mallu\nPrincipal, JSSATEB\nEmail: principal@jssateb.ac.in | Ph: 9480057349', 'cat': 'Chairman'},
                        {'sl': '2', 'name': 'Dr. SANJAY SHEKAR N C\nHOD, Dept. of Civil Engineering, JSSATEB\nEmail: hodciv@jssateb.ac.in | Ph: 9535274064', 'cat': 'Convener'},
                        {'sl': '3', 'name': 'Dr. M.C. NATARAJA\nProfessor, M.S. Ramaiah Institute of Technology\nEmail: natarajamc96@gmail.com | Ph: 9880447742', 'cat': 'Academia Rep'},
                        {'sl': '4', 'name': 'Dr. L R MANJUNATH\nGeneral Manager-Marketing, JSW Cement Limited\nEmail: lrmanjunatha@gmail.com | Ph: 9480682100', 'cat': 'Industry Rep'},
                        {'sl': '5', 'name': 'Er. MANJUNATHA R\nAirport Director\nEmail: apdmysuru@aai.aero | Ph: 9986926035', 'cat': 'Industry Rep'},
                        {'sl': '6', 'name': 'Dr. MOHAN RAO K L\nChairman, INSTRUCT, Founder Director Koushalya Shale\nEmail: klmohanrao@gmail.com | Ph: 9343509933', 'cat': 'Industry Rep'},
                        {'sl': '7', 'name': 'Mr. M. RAMESH\nProprietor, 5M Consultants, Jayanagar, Bangalore\nEmail: ramesh@5mconsultants.com | Ph: 9844138762', 'cat': 'Parent Rep'},
                        {'sl': '8', 'name': 'Er. B. R. GOUTHAM RAJ\nManaging Director, Sadruda Constructions Pvt. Ltd\nEmail: raja.constructions93@gmail.com | Ph: 8884910878', 'cat': 'Alumni Rep'},
                        {'sl': '9', 'name': 'Er. NAVEEN KUMAR V\nManaging Director, Klarheit Valuers & Engg Services\nEmail: technical.karnataka@klarheitvaluers.com | Ph: 8095533001', 'cat': 'Alumni Rep'},
                        {'sl': '10', 'name': 'Ms. HARSHITHA.M.N\nAssistant Professor, Dept. of Civil, JSSATEB\nEmail: harshithamn@jssateb.ac.in | Ph: 9741846818', 'cat': 'Faculty Rep'},
                        {'sl': '11', 'name': 'Ms. Dakshitha M V\nUSN: 1JS22CV003\nEmail: dakshitha13datta@gmail.com | Ph: 701975326', 'cat': 'Student Rep'},
                        {'sl': '12', 'name': 'Mr. SHIVACHARANA H L\nUSN: 1JS22CV008\nEmail: shivacharan672004@gmail.com | Ph: 8277777042', 'cat': 'Student Rep'},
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
                ],
              ),
            ),

            // 5. Program Assessment Committee
            _buildSectionCard(
              title: 'PROGRAM ASSESSMENT COMMITTEE',
              icon: Icons.assessment_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('The Program Assessment Committee (PAC) is constituted to assess and ensure academic excellence and continuous quality improvement of the program.'),
                  const SizedBox(height: 10),
                  const Text('Key Roles:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  ...[
                    'Assist in framing Course Outcomes and mapping COs to POs / PSOs.',
                    'Contribute proactively in the Teaching-Learning Process of the program.',
                    'Suggest additional assessment techniques apart from standard CIE.',
                    'Verify the course and program attainment processes.',
                    'Verify action plans and their effective attainment in each course.',
                  ].map((role) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('• ', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                            Expanded(child: Text(role, style: const TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.3, fontWeight: FontWeight.w500))),
                          ],
                        ),
                      )),
                  const SizedBox(height: 10),
                  const Text('PAC Members:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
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
                        {'no': '1', 'name': 'Dr. Sanjay Shekhar N C', 'desig': 'Associate Professor & HOD', 'role': 'Chairman'},
                        {'no': '2', 'name': 'Dr. Hemalatha. H N', 'desig': 'Assistant Professor', 'role': 'Convener'},
                        {'no': '3', 'name': 'Dr. Abdul Razak B H', 'desig': 'Assistant Professor', 'role': 'Member'},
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

            // 6. Infrastructure Facility
            _buildSectionCard(
              title: 'INFRASTRUCTURE FACILITY',
              icon: Icons.home_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Excellent infrastructure with the state-of-the-art equipment and laboratory facilities.\nSpacious classrooms and well-stocked library.'),
                  const SizedBox(height: 14),
                  const Text('Details of Lab Facilities', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 8),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(1.8),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        ['Basic Surveying Practice Laboratory', 'Total Station\nElectronic Theodolite\nAuto Level\nTheodolite\nDumpy Levels\nPlanimeter\nPrismatic and Surveyor’s Compass\nPlane Table and Accessories'],
                        ['Geotechnical Engineering Laboratory', 'Direct Shear Test\nCBR Test setup\nPermeability apparatus\nConsolidation test setup\nTri-axial setup\nSwell Index test setup\nAtterberg limits setup\nVane shear motorized\nCompaction mould\nCore cutter and accessories\nSand replacement setup\nHydrometer\nSplit spoon'],
                        ['Environmental Engineering Laboratory', 'UV VIS Digital Spectrophotometer\nCOD Digester\nHot Air Oven\nMuffle Furnace\nMicrobiological Incubator\nDigital Conductivity\nDigital Flame photometer\nDigital pH meter\nDigital Nepholometer'],
                        ['Engineering Geology Laboratory', 'Reading lens with Bakelite handle\nBar magnet\nRocks specimens 100 each\nMineral charts\nRocks charts\nCleavage specimens\nFracture specimens\nHardness specimens\nMinerals specimens of 100 Nos'],
                        ['Concrete And Highway Material Laboratory', 'Compression Testing Machine\nRebound Hammer\nUltrasonic Pulse Velocity testing apparatus\nCement Mortar and Concrete Permeability\nVariable Flow Type Air Permeability\nSlump Test Apparatus\nVee-Bee Consistometer\nCompaction Factor Apparatus\nUniversal Penetrometer\nMarshall Apparatus\nLos Angeles Abrasion'],
                        ['Computer Aided Design Laboratory', 'STADD Pro V8i\nAuto CAD 2019\nComputers\nA3 printer'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(9), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(9), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500, height: 1.3))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Additional Lab Facility', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 8),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(1.8),
                    },
                    children: const [
                      TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: Colors.white),
                        children: [
                          Padding(padding: EdgeInsets.all(9), child: Text('Project Lab', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                          Padding(padding: EdgeInsets.all(9), child: Text('Department has setup laboratory to carry out various funded projects and consultancy work.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500, height: 1.3))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Class room', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('Department has seven spacious class rooms with adequate seating capacity. Each class room is provided with Computer system, LCD Projector with screen facility for Audio/ Visual purpose. In addition Green glass board and Podium are provided in each class rooms.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Seminar/Auditorium facility', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('Department has a well-equipped seminar hall which is acoustically designed for good audio listening, with 150 seating capacity. A venue for knowledge enhancement of students and faculties by conducting invited talks, seminars, workshops and many other activities.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Department Library', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('The department has well maintained library with around 180+ books, previous year project reports, Seminar Reports, Laboratory Manuals, Civil Engineering Code Books, Journals / Magazines, Course Materials, Power Point Presentations and Newspapers are made available in the Department Library.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Photo Gallery (9 Facilities)', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 8),
                  ...[
                    {'title': 'Basic Survey Lab', 'file': 'civil_lab_survey.jpg'},
                    {'title': 'Geotechnical Engineering Laboratory', 'file': 'civil_lab_geotechnical.jpg'},
                    {'title': 'Environmental Engineering Laboratory', 'file': 'civil_lab_environmental.jpg'},
                    {'title': 'Engineering Geology Laboratory', 'file': 'civil_lab_geology.jpg'},
                    {'title': 'Computer Aided Design Laboratory', 'file': 'civil_lab_cad.jpg'},
                    {'title': 'Concrete And Highway Material Laboratory', 'file': 'civil_lab_concrete.jpg'},
                    {'title': 'Class Rooms', 'file': 'civil_classrooms.jpg'},
                    {'title': 'Seminar/Auditorium facility', 'file': 'civil_seminar.jpg'},
                    {'title': 'Library', 'file': 'civil_library.jpg'},
                  ].map((photo) {
                    final imgPath = 'assets/images/${photo['file']}';
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _openImageViewer(context, imgPath, photo['title']!),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                imgPath,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  color: Colors.grey.shade200,
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.image_rounded, size: 36, color: JSSColors.textMuted),
                                        const SizedBox(height: 4),
                                        Text('Save as: ${photo['file']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    photo['title']!,
                                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            // 7. Teaching Faculty (Optimized Table with compact padding & proportional column widths)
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
                          'name': 'Dr. SANTHOSH.B.S',
                          'qual': 'B.E., M.Tech., Ph.D.\n(Structural Engineering)',
                          'desig': 'Professor',
                          'exp': '15',
                          'doj': '13-09-10',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Dr%20SANTHOSH%20B%20S%20(17-09-2024).pdf',
                          'email': 'santhoshbs@jssateb.ac.in'
                        },
                        {
                          'no': '2',
                          'name': 'Dr. SANJAY SHEKAR NC',
                          'qual': 'B.E., M.Tech., Ph.D.\n(Water Resources Engineering)',
                          'desig': 'Associate Professor & HOD',
                          'exp': '13',
                          'doj': '7-2-20',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Dr.%20Sanjay%20Shekar%20N%20C%202024.pdf',
                          'email': 'sanjayshekarnc@jssateb.ac.in'
                        },
                        {
                          'no': '3',
                          'name': 'Dr. HEMALATHA.HN',
                          'qual': 'B.E., M.Tech., Ph.D.\n(Environmental Engineering)',
                          'desig': 'Associate Professor',
                          'exp': '17',
                          'doj': '16-6-10',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/civil/profile/HEMALATHA_H%20_N.pdf',
                          'email': 'hemalathahn@jssateb.ac.in'
                        },
                        {
                          'no': '4',
                          'name': 'Dr. ABDUL RAZAK.BH',
                          'qual': 'B.E., M.Tech., Ph.D.\n(Structural Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '14',
                          'doj': '27-11-11',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Dr_ABDUL_RAZAK_B_H%202024.pdf',
                          'email': 'abdulrazakbh@jssateb.ac.in'
                        },
                        {
                          'no': '5',
                          'name': 'Dr. SHASHI KUMARA S R',
                          'qual': 'B.E., M.E., Ph.D.\n(Quality Assessment of Concrete)',
                          'desig': 'Assistant Professor',
                          'exp': '18',
                          'doj': '29-5-13',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/Dr_SHASHIKUMARA_S_R%202024.pdf',
                          'email': 'shashikumarsr@jssateb.ac.in'
                        },
                        {
                          'no': '6',
                          'name': 'Mrs. RASHMI.S.M',
                          'qual': 'B.E., M.Tech.\n(Highway Technology)',
                          'desig': 'Assistant Professor',
                          'exp': '9',
                          'doj': '18-7-16',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/RASHMI_S_M%202024.pdf',
                          'email': 'rashmism@jssateb.ac.in'
                        },
                        {
                          'no': '7',
                          'name': 'Mr. ABHISHEK.R',
                          'qual': 'B.E., M.Tech. (Ph.D.)\n(Construction Management)',
                          'desig': 'Assistant Professor',
                          'exp': '9',
                          'doj': '29-9-16',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/ABHISHEK_R%202024.pdf',
                          'email': 'abhishekr@jssateb.ac.in'
                        },
                        {
                          'no': '8',
                          'name': 'Ms. HARSHITHA.M.N',
                          'qual': 'B.E., M.Tech.\n(Structural Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '9',
                          'doj': '7-10-16',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/civil/profile/JSSATEB-CIVIL-Profile-HARSHITHA_M_N.pdf',
                          'email': 'harshithamn@jssateb.ac.in'
                        },
                        {
                          'no': '9',
                          'name': 'Mr. PRAMUKH.N',
                          'qual': 'B.E., M.Tech.\n(Transportation Engineering and Management)',
                          'desig': 'Assistant Professor',
                          'exp': '9',
                          'doj': '3-8-17',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/images/civil/profile/PRAMUKH_N.pdf',
                          'email': 'pramukhn@jssateb.ac.in'
                        },
                        {
                          'no': '10',
                          'name': 'Mrs. APOORVA S',
                          'qual': 'B.E., M.Tech.\n(Structural Engineering)',
                          'desig': 'Assistant Professor',
                          'exp': '10',
                          'doj': '9-9-19',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/APOORVA_S%202024.pdf',
                          'email': 'apoorvas@jssateb.ac.in'
                        },
                        {
                          'no': '11',
                          'name': 'Mr. BASAVARAJ AKKI',
                          'qual': 'B.E., M.Tech.\n(Highway Technology)',
                          'desig': 'Assistant Professor',
                          'exp': '9',
                          'doj': '19-9-19',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/BASAVARAJ_AKKI%202024.pdf',
                          'email': 'basavarajakki@jssateb.ac.in'
                        },
                        {
                          'no': '12',
                          'name': 'Dr. P. NAGABHUSHAN',
                          'qual': 'M.Sc., Ph.D., PGDH, B.LISc.\n(Environmental Science)',
                          'desig': 'Assistant Professor',
                          'exp': '33',
                          'doj': '19-10-20',
                          'assoc': 'Temporary',
                          'pdf': 'https://jssateb.ac.in/assets/Dr_P_NAGABHUSHANA-Profile%202024.pdf',
                          'email': 'drpnagabhushan@jssateb.ac.in'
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

            // 8. Technical Staff (Optimized Table)
            _buildSectionCard(
              title: 'TECHNICAL STAFF',
              icon: Icons.support_agent_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 560),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FixedColumnWidth(125),
                      2: FixedColumnWidth(60),
                      3: FixedColumnWidth(95),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Qual.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Mr. Mallesh T V', 'DME', 'Instructor', '11', 'malleshtv@jssateb.ac.in'],
                        ['2', 'Mrs. Yashumathi V', 'DCE', 'Instructor', '9', 'yashumathiv@jssateb.ac.in'],
                        ['3', 'Mr. Mahesha', 'DCE', 'Instructor', '7', 'mahesha_civ@jssateb.ac.in'],
                        ['4', 'Ms. Tejashwini K S', 'DCE', 'Instructor', '6', 'tejashwiniks@jssateb.ac.in'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 9. Supporting Staff (Optimized Table)
            _buildSectionCard(
              title: 'SUPPORTING STAFF',
              icon: Icons.badge_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 560),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FixedColumnWidth(135),
                      2: FixedColumnWidth(60),
                      3: FixedColumnWidth(85),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Qual.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Mr. D P Prakash', 'ITI', 'Helper', '16', 'prakashdp@jssateb.ac.in'],
                        ['2', 'Mr. Mahadevaswamy S', 'ITI', 'Helper', '15', 'mahadevaswamys@jssateb.ac.in'],
                        ['3', 'Mr. Mahadevaswamy B', 'ITI', 'Helper', '7', 'mahadevaswamy@jssateb.ac.in'],
                        ['4', 'Mr. Chaluvaraju V', 'SSLC', 'Attender', '27', 'chaluvarajuv@jssateb.ac.in'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 10. FDPs / Conferences / Workshops Organized
            _buildSectionCard(
              title: 'FDPS / CONFERENCES / WORKSHOPS ORGANIZED',
              icon: Icons.event_note_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('• Regularly organizes National Conferences on Emerging Trends in Civil Engineering (NCETCE).\n'
                      '• Conducts Faculty Development Programs (FDPs) on sustainable construction technologies and advanced geotechnical design.\n'
                      '• Hosts student skill development workshops and expert technical lectures.'),
                  const SizedBox(height: 14),
                  _buildPdfCard('FDPs/Conferences/Workshops organized (PDF)', 'https://jssateb.ac.in/assets/civil%20202024%2020FDPConferenceWorkshop_Organised.pdf'),
                ],
              ),
            ),

            // 11. Department Forum
            _buildSectionCard(
              title: 'DEPARTMENT FORUM',
              icon: Icons.forum_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Department regularly conducts various activities under Civil Engineering Association (CEA) to enhance the knowledge of students. Department is associated with various professional bodies, which has supported the department in conducting various national and international programs. The details of the professional bodies are mentioned below:'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1.5), 2: FixedColumnWidth(90)},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Professional Body', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Type of Association', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Year of association', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                        ],
                      ),
                      ...[
                        ['Indian Concrete Institute-Karnataka, Bangalore Centre', 'Student Chapter', '2012'],
                        ['Association of Consulting Civil Engineers (India) - Bangalore Centre', 'Organizational membership', '2012'],
                        ['Builders Association of India - Bangalore Centre', 'Patron Member', '2019'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon, height: 1.3), textAlign: TextAlign.center)),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildPdfCard('Activities conducted under this forum (PDF)', 'https://jssateb.ac.in/assets/civil%20-2024-%20Department_Forum.pdf'),
                ],
              ),
            ),

            // 12. Research Initiatives
            _buildSectionCard(
              title: 'RESEARCH INITIATIVES',
              icon: Icons.biotech_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Research Guide and Scholars\nCurrently 7 faculty members are with PhD and are engaged in research activities. Faculty Members with PhD Degree and specialization are mentioned below:'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(40), 1: FlexColumnWidth(1.2), 2: FlexColumnWidth(1.8)},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Sl No', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('Faculty with Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('Specialization', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                        ],
                      ),
                      ...[
                        ['1', 'Dr. Santhosh B S\nProfessor', 'Structural Engineering\nConcrete Technology.'],
                        ['2', 'Dr. Sanjay Shekar N C\nAssociate Professor', 'Geospatial Technology and Applications in Civil Engineering.\nWater Resources Engineering.'],
                        ['3', 'Dr. H N Hemalatha\nAssociate Professor', 'Environmental Engineering.'],
                        ['4', 'Dr. Abdul Razak B H\nAssistant Professor', 'Structural Engineering\nConcrete Technology.'],
                        ['5', 'Dr. Vivek S\nAssistant Professor', 'Geotechnical Engineering.\nGround Improvement Techniques.'],
                        ['6', 'Dr. Shashikumara S R\nAssistant Professor', 'Flexural Performance of Fibre Reinforced and Polymer Modified Concrete.\nOptimization of Concrete Mixes.\nQuality Assessment of Concrete.\nIntegrated Contract Management and Property Value Assessment.'],
                        ['7', 'Dr. P Nagabhushan\nAssistant Professor', 'Geology.\nEnvironmental Science.\nGround Water.'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(9), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(9), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(9), child: Text(row[2], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w500, height: 1.3))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Research Initiatives', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('Students and research scholars are encouraged to take up inter disciplinary research in various domains like Transportation Engineering, Highway Engineering, Hydraulics and Water Resource Management, Remote Sensing and GIS, Soft computing, etc.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Publications', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('The faculties of the program are actively involved in publication of the technical/research papers in various national and international journals and conferences.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Funded Projects', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('The faculty members of the department are involved in carrying out research activities and funding is also sanctioned from various agencies to encourage the research works.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Consultancy', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('The faculty members of the department are also actively involved in consultancy work in addition to their regular academic work. The department undertakes consultancy services both from government and private organizations and generates the revenue to the extent of Rs.20 to Rs.25 lakh per year trough soil testing, material testing, water and wastewater tests, road design, Third party inspection and Proof checking, survey works., etc.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Faculty Pursuing PhD', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('Faculties are encouraged to do Ph.D. and currently seven faculties have registered and pursuing their Ph.D.', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Industry Institute Interaction', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                        SizedBox(height: 6),
                        Text('Following is the action plan for industry collaboration:', style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500)),
                        SizedBox(height: 8),
                        Text('• Inviting industries for setting up competency centers in emerging technology areas.'),
                        SizedBox(height: 4),
                        Text('• To identify the various avenues through which we can interact with local firms, businesses and other intermediaries in relation to research and innovative activity.'),
                        SizedBox(height: 4),
                        Text('• Contacting companies and getting consultancy, research work.'),
                        SizedBox(height: 4),
                        Text('• Having industry experts in college committees and advisory board.'),
                        SizedBox(height: 4),
                        Text('• Guest Lecture by experienced person from industry.'),
                        SizedBox(height: 4),
                        Text('• Organizing workshop/seminar periodically and invite the corporate people to deliver lecture and interact.'),
                        SizedBox(height: 4),
                        Text('• Industrial visit, Expos, Exhibitions for students, Faculty.'),
                        SizedBox(height: 4),
                        Text('• Panel Discussions, CEO Interactions.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: const Text('Industry Institute Interaction\nThe department has signed MoU’s with the following organizations', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13, height: 1.3)),
                  ),
                  const SizedBox(height: 10),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(40), 1: FlexColumnWidth()},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Sl.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Organization / Company Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        ['1', 'M/S Sobha Developers Ltd (Pre-cast concrete product division), Bengaluru.'],
                        ['2', 'M/S Design Tree Service consultants Pvt. Ltd., Bengaluru.'],
                        ['3', 'M/S Habitat constructions and development.'],
                        ['4', 'M/S Karnataka Public works, ports and inland water transport department.'],
                        ['5', 'M/S Ramco Cements Pvt. Ltd.'],
                        ['6', 'M/S Bengaluru Metro Rail Corporation Limited (BMRCL).'],
                        ['7', 'M/S UltraTech Cement.'],
                        ['8', 'M/S Clear water dynamics.'],
                        ['9', 'M/S CADD Center, Kengeri.'],
                        ['10', 'M/S Sadruda constructions Pvt. Ltd.'],
                        ['11', 'M/S B.G. Shrike construction technology Pvt. Ltd.'],
                        ['12', 'M/S Hombale Constructions and Estates Pvt. Ltd.'],
                        ['13', 'M/S Zeal Constructions.'],
                        ['14', 'M/S VRK Construction Pvt. Ltd.'],
                        ['15', 'M/S Protect Infrastructure Systems Pvt. Ltd.'],
                        ['16', 'M/S SRC Company Infra Pvt. Ltd.'],
                        ['17', 'M/S Mecadezcore technologies Pvt. Ltd.'],
                        ['18', 'M/S KlarheitValuers and Engineering service Pvt Ltd.'],
                        ['19', 'M/S Qualiex civil design and consultancy.'],
                        ['20', 'M/S JK Cement Ltd.'],
                        ['21', 'M/S Navami Builders & Developers Pvt. Ltd.'],
                        ['22', 'M/S Karnataka Ready Concrete Mix.'],
                        ['23', 'M/S Sri Chowdeshwari Concrete India Pvt. Ltd.'],
                        ['24', 'M/S Synergy school of business skills.'],
                      ].map((mRow) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(mRow[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(mRow[1], style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildPdfCard('Consultancy Details (Year Wise) (PDF)', 'https://jssateb.ac.in/assets/images/civil/research.pdf'),
                ],
              ),
            ),

            // 13. Placements
            _buildSectionCard(
              title: 'PLACEMENTS',
              icon: Icons.work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Students of the Civil Engineering department have secured excellent placement and higher studies opportunities in core construction firms and premier institutions:'),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 580),
                      child: Table(
                        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                        columnWidths: const {
                          0: FixedColumnWidth(160),
                          1: FlexColumnWidth(1),
                          2: FlexColumnWidth(1),
                          3: FlexColumnWidth(1),
                          4: FlexColumnWidth(1),
                          5: FlexColumnWidth(1),
                          6: FlexColumnWidth(1),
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
                              Padding(padding: EdgeInsets.all(8), child: Text('2018-19', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.all(8), child: Text('2017-18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                            ],
                          ),
                          ...[
                            ['No of students', '86', '117', '67', '66', '58', '46'],
                            ['No of students placed', '9', '12', '16', '03', '30', '21'],
                            ['Higher studies', '3', '01', '06', '06', '03', '11'],
                          ].map((row) {
                            return TableRow(
                              decoration: const BoxDecoration(color: Colors.white),
                              children: [
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.w900))),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[2], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[3], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[4], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[5], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.all(9), child: Text(row[6], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Placement Details (Year-Wise) (PDF)', 'https://jssateb.ac.in/assets/CE_Placements.pdf'),
                ],
              ),
            ),

            // 14. Extra-Curricular Activities
            _buildSectionCard(
              title: 'EXTRA-CURRICULAR ACTIVITIES',
              icon: Icons.sports_kabaddi_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Students of Civil department have excelled in Extra-curricular activities that are conducted in the department and students have participated and won prizes in many inter-college and university levels. The list of activities listed here:'),
                  const SizedBox(height: 14),
                  _buildPdfCard('Extra-Curricular Activities (PDF)', 'https://jssateb.ac.in/assets/Civil-Extra-Curricular-Activity.pdf'),
                ],
              ),
            ),

            // 15. Events and Seminars / Workshops
            _buildSectionCard(
              title: 'EVENTS AND SEMINARS / WORKSHOPS',
              icon: Icons.local_activity_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Workshops and seminars organized by the department for students:'),
                  const SizedBox(height: 14),
                  _buildPdfCard('Events and Seminars / Workshops (PDF)', 'https://jssateb.ac.in/assets/civil%20202024_TechnicalTalkSeminar_Organised%20(1).pdf'),
                ],
              ),
            ),

            // 16. Innovations by the faculty in teaching and learning
            _buildSectionCard(
              title: 'INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING',
              icon: Icons.lightbulb_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('In addition to the chalk and board method of teaching the faculty members adopt hybrid teaching, case study based assignments, model usage in teaching, activity based assignment, site visits and others to impart experiential learning for the students.\n\nGlimpse of initiatives taken by faculties to impart experiential learning for the students:'),
                  const SizedBox(height: 14),
                  ...['civil_innov1.jpg', 'civil_innov3.jpg', 'civil_innov5.jpg', 'civil_innov6.jpg'].map((imgName) {
                    final imgPath = 'assets/images/$imgName';
                    final imgIndex = ['civil_innov1.jpg', 'civil_innov3.jpg', 'civil_innov5.jpg', 'civil_innov6.jpg'].indexOf(imgName);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _openImageViewer(context, imgPath, 'Initiative ${imgIndex + 1}'),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                imgPath,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  color: Colors.grey.shade200,
                                  child: const Center(
                                    child: Icon(Icons.image_rounded, size: 40, color: JSSColors.textMuted),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Initiative Photo ${imgIndex + 1}',
                                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  _buildPdfCard('Innovation in Teaching & Learning (PDF)', 'https://jssateb.ac.in/assets/images/civil/CE_Innovation%20in%20Teaching%20&%20Learning.pdf'),
                ],
              ),
            ),

            // 17. Distinguished Alumni
            _buildSectionCard(
              title: 'DISTINGUISHED ALUMNI',
              icon: Icons.school_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Department of Civil has alumni of 1000+ and are working by contributing remarkably in professional, entrepreneurial and research segments. They are helping the students by providing technical assistance, training, technical talks, internships and placements.'),
                  const SizedBox(height: 14),
                  _buildPdfCard('Distinguished Alumni (PDF)', 'https://jssateb.ac.in/assets/civil%20202024_Distinguished_Alumni.pdf'),
                ],
              ),
            ),

            // 18. Content Beyond Syllabus & Gap Covered
            _buildSectionCard(
              title: 'CONTENT BEYOND SYLLABUS & GAP COVERED',
              icon: Icons.add_chart_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Content Beyond Syllabus (PDF)', 'https://jssateb.ac.in/assets/civil%20202024_CBS-DETAILS.pdf'),
                  const SizedBox(height: 10),
                  _buildPdfCard('Gap Covered Details (PDF)', 'https://jssateb.ac.in/assets/civil_GAP-DETAILS-Updated.pdf'),
                ],
              ),
            ),

            // 19. Publications
            _buildSectionCard(
              title: 'PUBLICATIONS',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 100+ Articles in Journals / Conferences. Some of the quality publications are listed here.\n\nPapers published in last five years:'),
                  const SizedBox(height: 10),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('International Journals', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('International Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('National Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          Padding(padding: EdgeInsets.all(10), child: Text('98', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(10), child: Text('06', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(10), child: Text('06', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Civil Department Publications (PDF)', 'https://jssateb.ac.in/assets/civil%20_Publication%20(1).pdf'),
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
