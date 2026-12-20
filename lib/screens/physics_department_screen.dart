import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class PhysicsDepartmentScreen extends StatefulWidget {
  const PhysicsDepartmentScreen({super.key});

  @override
  State<PhysicsDepartmentScreen> createState() => _PhysicsDepartmentScreenState();
}

class _PhysicsDepartmentScreenState extends State<PhysicsDepartmentScreen> {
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
          'Physics Department',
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
                        child: const Icon(Icons.science_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Physics Department',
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
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Featured Image Card (physicsimg.jpeg / physicsimg.jpg)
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
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg.jpeg', 'Physics Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/physicsimg.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/physicsimg.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, err, st) => Container(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.science_rounded, size: 42, color: JSSColors.primaryMaroon),
                                  SizedBox(height: 6),
                                  Text('Save image as: physicsimg.jpeg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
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
                            'Block A • Physics Dept',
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
                          'assets/images/hod_physics.jpg',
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
                              'Dr. Shashidhar R',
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
                            Text('hodphysics@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9844465346', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“There is symbiotic relation between Applied Physics and Engineering. Broadly speaking Engineering is applied Physics. The department has been working towards fulfilling its mission through a synergistic combination of teaching and research. The department has been conducting science quiz and guest lectures by eminent academicians to kindle the interest of the students. One of the major objectives of the department is to nurture the student’s talent in the area of core and applied physics, and ignite enthusiasm, interest and passion in the study of physics in relation with the professional course as a part of the curriculum. Also, to promote the students in the field of inter-disciplinary research. As the Head of the Department, I encourage my faculty and colleagues to be regular, punctual and disciplined with the work. I personally ensure that all my colleague always maintain a good relation with students, and motivate them in their regular academic activities with more efficiency.\n\n'
                    'The Physics department has been recognized as VTU research centre. All faculty members are recognised supervisor of the university and perusing research work and guiding students in their field of specialization.”',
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
                    '• Established in Block A with state-of-the-art laboratory infrastructure, catering to nearly 450 students each semester with dedicated faculty and staff.\n\n'
                    '• Supported by experienced faculty members with an average teaching experience of over 15 years, ensuring individual attention and academic excellence.\n\n'
                    '• Equipped with a Physics Laboratory (180 Sq. meters) and an established Skill Lab (100 Sq. meters) focusing on engineering branch-specific applications.\n\n'
                    '• Recognized as a VTU Research Centre with upcoming PG programmes in Medical Physics and advanced research laboratories.',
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
                    'Creating a thrust for research with societal concern by way of clear understanding the fundamentals of science and applying it to the real-time situation.',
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
                    '1. To mould a budding engineer with the finer aspects of the basics of Physics.\n\n'
                    '2. To explore the opportunities to innovate in contributing to the advancement of Science and Technology.',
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

            // 1. PROGRAM OUTCOMES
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

            // 2. DEPARTMENT ADVISORY BOARD / COMMITTEE
            _buildSectionCard(
              title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
              icon: Icons.group_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('The department Academic advisory committee comprises of Principal, Head of Department, Senior faculties, three external academician, one parent and student members. The committee will review the academic quality and suggest improvements in the related areas.'),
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
                          'name': 'Dr. Bhimasen Soragaon\nPrincipal(I/C),\nJSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in, Ph No: 9448234414',
                          'cat': 'Internal Academician Chairman'
                        },
                        {
                          'sl': '2',
                          'name': 'Dr. R. Shashidhar\nAssociate Professor & Head Department of Physics,\nJSS Academy of Technical Education, Bengaluru,\nE-mail: shashidharr@jssateb.ac.in, Ph No: +91-9844465346',
                          'cat': 'Internal Academician Member'
                        },
                        {
                          'sl': '3',
                          'name': 'Dr. Doreswamy B H\nProfessor and Head Department of Physics,\nS J B Institute of Technology, Bangalore,\nE-mail: phyhod@sjbit.edu.in, Ph No: +91-9559318776',
                          'cat': 'External Academician Member'
                        },
                        {
                          'sl': '4',
                          'name': 'Dr. C. Pandurangappa\nAssociate Professor and Head Department of Physics,\nR.N.S College of Engineering, Bangalore\nE-mail: Cpandu@gmail.com, Ph No: +91-97418 54545',
                          'cat': 'External Academician Member'
                        },
                        {
                          'sl': '5',
                          'name': 'Dr. K S Kiran\nProfessor of Physics, Faculty of Engineering Technology Department of Physics, Jain Deemed to be University, Jakkasandra post, Bengaluru-562112\nE-mail: kiranphy18@gmail.com, Ph No: +91-9448419437',
                          'cat': 'Parent'
                        },
                        {
                          'sl': '6',
                          'name': 'Advaitha kiran\nDepartment of Electronics & Communication Engg,\nJ S S Academy of Technical Education, Srinivasapura Post, Bengaluru-60\nE-mail: addu2306@gmail.com, Ph No: +91-6362560042',
                          'cat': 'Student'
                        },
                        {
                          'sl': '7',
                          'name': 'Dr. Nityanand Choudhary\nProfessor, Department of Physics,\nJSS Academy of Technical Education, Bengaluru,\nE-mail: hod.physics@jssateb.ac.in, Ph No: 9899404999',
                          'cat': 'Internal Academician Convener'
                        },
                        {
                          'sl': '8',
                          'name': 'Dr. S. Prasanna Kumar\nProfessor Department of Physics,\nJSS Academy of Technical Education, Bengaluru,\nE-mail: prasannakumars@jssateb.ac.in, Ph No: +91-9448842583',
                          'cat': 'Internal Academician Member'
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
                        {'no': '1', 'name': 'Dr. Nityanand Choudhary', 'desig': 'Professor', 'role': 'Chairman'},
                        {'no': '2', 'name': 'Dr. S. Prasanna Kumar', 'desig': 'Professor', 'role': 'Member'},
                        {'no': '3', 'name': 'Dr. R. Shashidhar', 'desig': 'Associate Professor & HOD', 'role': 'Member'},
                        {'no': '4', 'name': 'Dr. Abhilasha Singh', 'desig': 'Assistant Professor', 'role': 'Convener'},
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

            // 3. INFRASTRUCTURE FACILITY
            _buildSectionCard(
              title: 'INFRASTRUCTURE FACILITY',
              icon: Icons.home_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Details of Lab facilities', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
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
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(9),
                            child: Text('Engineering Physics Laboratory', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold, height: 1.3)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(9),
                            child: Text(
                              'Astronomical Telescope with Accessories, B-H Graph Apparatus, Function Generator - KFG 201, Laser kit, Optical bench research type, Self-Recording Rain Gauge with Spare Recording Graphs, Transistor trainer kit, Photodiode Expt. Setup - PD 501, Black Body Radiator Expt. Setup - BBR 301 (Stefan\'s Constant), Fermi Energy Expt. Setup - FE 501, Resonance Expt. Setup - RES201, Planck\'s constant Expt. Setup - PLA 301, Ultrasonic Interferometer\n\n'
                              'Department has spacious laboratory with adequate seating capacity. It is provided with Computer system - Printer, LCD Projector with screen facility for Audio/ Visual purpose. In addition to Green glass board.',
                              style: const TextStyle(color: JSSColors.textDark, fontSize: 11, fontWeight: FontWeight.w500, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Color(0xFFFAF8F3)),
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(9),
                            child: Text('Research Centre', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold, height: 1.3)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(9),
                            child: Text(
                              'Homemade Spray pyrolysis unit, Homemade Muffle furnace, Homemade Hot probe setup, Homemade sheet resistivity measurement setup, Digital Picoammeter, High value Power Supply, Voltage Variac, Vacuum Oven, Vacuum Pump with trolley & regulator, Rotatory Pump (Oil Based), Digital temperature Controller, Magnetic stirrer with hot plate, PH meter, Tripple beam balance, Physical balance, Function generator, Digital stop clock, Multimeter, Retrack DC regulated single and dual power supply, Galavanometer, Battery eliminator, Ultrasonicator.',
                              style: const TextStyle(color: JSSColors.textDark, fontSize: 11, fontWeight: FontWeight.w500, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('PHOTO GALLERY', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 8),
                  ...[
                    {'title': 'Engineering Physics Laboratory (1)', 'file': 'physics_lab_eng1.jpg'},
                    {'title': 'Engineering Physics Laboratory (2)', 'file': 'physics_lab_eng2.jpg'},
                    {'title': 'Engineering Physics Laboratory (3)', 'file': 'physics_lab_eng3.jpg'},
                    {'title': 'Physics Research Centre (1)', 'file': 'physics_lab_eng4.jpg'},
                    {'title': 'Physics Research Centre (2)', 'file': 'physics_research1.jpg'},
                    {'title': 'Physics Research Centre (3)', 'file': 'physics_research2.jpg'},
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

            // 4. TEACHING FACULTY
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
                          'name': 'Dr. Nityanand Choudhary',
                          'qual': 'B.Sc.(H), M.Sc., Ph.D.\n(Amorphous Semiconductor Physics)',
                          'desig': 'Professor & First Year Coordinator',
                          'exp': '29',
                          'doj': '1-1-16',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Dr%20Nityanand%20Choudhary%20(1).pdf',
                          'email': 'nityanandchoudhary@jssateb.ac.in'
                        },
                        {
                          'no': '2',
                          'name': 'Dr. Prasanna Kumar S',
                          'qual': 'B.Sc., M.Sc., Ph.D.\n(Radiation Nuclear Physics)',
                          'desig': 'Professor',
                          'exp': '29',
                          'doj': '20-9-99',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Dr_Prasanna_Kumar_S%202026.pdf',
                          'email': 'prasannakumars@jssateb.ac.in'
                        },
                        {
                          'no': '3',
                          'name': 'Dr. Shashidhar R',
                          'qual': 'B.Sc., M.Sc., Ph.D.\n(Condensed Matter Physics)',
                          'desig': 'Associate Professor & Head',
                          'exp': '29',
                          'doj': '26-11-97',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Dr_R_Shashidhar.pdf',
                          'email': 'shashidharr@jssateb.ac.in'
                        },
                        {
                          'no': '4',
                          'name': 'Dr. Abhilasha Singh',
                          'qual': 'B.Sc., M.Sc., Ph.D.\n(Liquid Crystals)',
                          'desig': 'Assistant Professor',
                          'exp': '10',
                          'doj': '5-11-16',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Dr_Abhilasha_Singh%20(1).pdf',
                          'email': 'abhilashasingh@jssateb.ac.in'
                        },
                        {
                          'no': '5',
                          'name': 'Mrs. Sushma K C',
                          'qual': 'B.Sc., M.Sc., (Ph.D.)\n(Condensed Matter Physics)',
                          'desig': 'Assistant Professor',
                          'exp': '15',
                          'doj': '29-8-18',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Dr_Sushma_KC-2026.pdf',
                          'email': 'sushmakc@jssateb.ac.in'
                        },
                        {
                          'no': '6',
                          'name': 'Mr. Mohanakumara L B',
                          'qual': 'B.Sc., B.Ed, M.Sc., (Ph.D.)\n(Condensed Matter Physics, Material Science)',
                          'desig': 'Assistant Professor',
                          'exp': '12',
                          'doj': '13-07-2022',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_PHY_Profile_Mohanakumara_L_B%202026.pdf',
                          'email': 'mohankumarlb@jssateb.ac.in'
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

            // 5. TECHNICAL STAFF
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
                      1: FixedColumnWidth(130),
                      2: FixedColumnWidth(90),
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
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Mrs. Jyothi H R', 'M.Sc., B.Ed.', 'Instructor', '07', 'jyothihr@jssateb.ac.in'],
                        ['3', 'Mr. Bhaskar.R', 'BE', 'Instructor', '8', 'bhaskarr@jssateb.ac.in'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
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

            // 6. SUPPORTING STAFF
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
                      2: FixedColumnWidth(80),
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
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Mr. Shivamurthy', 'I.T.I', 'Lab Helper', '14', 'shivamurthy@jssateb.ac.in'],
                        ['2', 'Mrs. Shanthamma C', 'PUC', 'Attender', '29', 'shanthammac@jssateb.ac.in'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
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

            // 7. FDPS / CONFERENCES / WORKSHOPS ORGANIZED
            _buildSectionCard(
              title: 'FDPS / CONFERENCES / WORKSHOPS ORGANIZED',
              icon: Icons.event_note_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('• Regularly organizes science quizzes, guest lectures by eminent academicians, and skill development programs to kindle student interest in applied physics.'),
                  const SizedBox(height: 12),
                  _buildPdfCard('FDPs-Conferences-Workshops phy 2024', 'https://jssateb.ac.in/assets/images/phy/FDPs-Conferences-Workshops%20%20phy%2020241.pdf'),
                ],
              ),
            ),

            // 8. RESEARCH INITIATIVES
            _buildSectionCard(
              title: 'RESEARCH INITIATIVES',
              icon: Icons.biotech_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Research Centre of the Department was recognized in 2017 to register the scholar for Ph.D. VTU Research Centre in the Department of Physics started in the year 2017-, with provision for Ph.D. (Full Time / Part Time). Since last four years four students have registered for Ph.D. under the different faculties of the department. Some of the students have completed their comprehensive viva and are in process of completion of their work',
                  ),
                  const SizedBox(height: 16),
                  const Text('External Research scholar Pursuing Ph.D under VTU Research Centre, Physics Dept.', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 8),

                  // Grouped Card Layout for Research Scholars
                  ...[
                    {
                      'sr': '1',
                      'guide': 'Dr. R Shashidhar',
                      'scholars': [
                        {
                          'name': 'R S Madhukeswara (Part Time)',
                          'topic': 'Micro structural, electrical & optical characterization of titanium dioxide and copper oxide thin films prepared by spray pyrolysis and chemical bath deposition techniques towards the development of sensor and solar cell.',
                          'reg': '2016',
                          'status': 'Comprehensive viva completed'
                        },
                        {
                          'name': 'Prakasha G S (Part Time)',
                          'topic': 'Micro structural, electrical & optical characterization of zinc oxide and tin sulfide thin films prepared by spray pyrolysis and sol gel spin coating techniques towards the development of sensor and solar cell.',
                          'reg': '2016',
                          'status': 'Open seminar-1 completed'
                        },
                        {
                          'name': 'Bharath M J (Part Time)',
                          'topic': 'Fabrication & characterization of low cost Dye Sensitized Solar Cells (DSSC) employing natural dyes',
                          'reg': '2017',
                          'status': 'Course work completed'
                        },
                      ],
                    },
                    {
                      'sr': '2',
                      'guide': 'Dr. R Shashidhar & Prof. Nityanand Choudhary (Co-Guide)',
                      'scholars': [
                        {
                          'name': 'Anand B C (Full Time)',
                          'topic': 'Micro Structural, Compositional, Electrical & Optical Characterization Of Doped & Undoped Tin Dioxide Thin Films Prepared By Spray Pyrolysis And Chemical Bath Deposition Techniques Towards The Development Of Sensor And Solar Cell.',
                          'reg': '2016',
                          'status': 'Ph.D awarded in 2023'
                        },
                      ],
                    },
                  ].map((group) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: JSSColors.primaryMaroon,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text('Sr. ${group['sr']}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Guide: ${group['guide']}',
                                    style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ...((group['scholars'] as List).map((sch) {
                            return Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(color: JSSColors.goldenAccent.withValues(alpha: 0.2)),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          sch['name']!,
                                          style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w800, fontSize: 12),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: JSSColors.goldenAccent.withValues(alpha: 0.25),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text('Reg: ${sch['reg']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 10, fontWeight: FontWeight.bold)),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Topic: ${sch['topic']}',
                                    style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.check_circle_rounded, size: 13, color: JSSColors.primaryMaroon),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Status: ${sch['status']}',
                                        style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          })),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 16),
                  const Text('Research Guides and Areas Available for Ph.D Programs', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 8),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(35),
                      1: FixedColumnWidth(170),
                      2: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('Research Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Area of Specialization', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Dr. Nityanand Choudhary', 'Amorphous Semiconductor Physics'],
                        ['2', 'Dr. Prasanna Kumar S', 'Nuclear Radiation Physics'],
                        ['3', 'Dr. R Shashidhar', 'Condensed Matter Physics'],
                        ['4', 'Dr. Abhilasha Singh', 'Liquid Crystals'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 9. INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING
            _buildSectionCard(
              title: 'INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING',
              icon: Icons.lightbulb_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('In addition to the chalk and board method of teaching the faculty adopt various methods of teaching such as flipped classroom, on site teaching, case study demonstration, seminar assignments, National Programme on Technology Enhanced Learning (NPTEL) video class room, demonstration through working models and flip grid assignment.'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(35),
                      1: FlexColumnWidth(1.2),
                      2: FlexColumnWidth(1.8),
                      3: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('Course & Code', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Innovative/Novel Approach Practiced', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Learning Style', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        ['1', 'Engineering Physics\n21PHY12/22', 'PPT, Pen & Tab, You tube video link.', 'Curriculum-based-Learning'],
                        ['2', 'Engineering Physics Practical\n21PHYL16/26', 'PPT, Pen & Tab, You tube video link.', 'Curriculum-based-Learning'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Innovations in TLP', 'https://jssateb.ac.in/assets/images/phy/Innovations11.pdf'),
                ],
              ),
            ),

            // 10. PUBLICATIONS
            _buildSectionCard(
              title: 'PUBLICATIONS',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 31+ Articles in Journals / Conferences. Some of the quality publications are listed here.\n\nPapers published in last Five years:'),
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
                          Padding(padding: const EdgeInsets.all(10), child: Text('20', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                          Padding(padding: const EdgeInsets.all(10), child: Text('00', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                          Padding(padding: const EdgeInsets.all(10), child: Text('01', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Publications_Physics', 'https://jssateb.ac.in/assets/images/phy/Publications_Physics.pdf'),
                ],
              ),
            ),

            // 11. DEPARTMENT NEWSLETTERS & SKILL LAB REPORTS
            _buildSectionCard(
              title: 'DEPARTMENT NEWSLETTERS & SKILL LAB REPORTS',
              icon: Icons.newspaper_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Department Enews Letter(Vol 3,2024-25)', 'https://jssateb.ac.in/assets/Newsletter_Physics_Volume%203.pdf'),
                  _buildPdfCard('Department Enews Letter(Vol 2,2023-24)', 'https://jssateb.ac.in/assets/Newsletter_Physics_Volume%202.pdf'),
                  _buildPdfCard('Department Enews Letter(Vol 1,2022-23)', 'https://jssateb.ac.in/assets/Newsletter_Physics_Volume%201.pdf'),
                  _buildPdfCard('Skill lab report_2024-25_odd sem', 'https://jssateb.ac.in/assets/Skill%20lab%20Report_2024-25_odd.pdf'),
                  _buildPdfCard('Skill lab report_2023-24_odd sem', 'https://jssateb.ac.in/assets/Skill%20lab%20report_2023-24_odd.pdf'),
                  _buildPdfCard('Skill lab report_2023-24_even sem', 'https://jssateb.ac.in/assets/Skill%20lab%20report_2023-24_even.pdf'),
                  _buildPdfCard('Skill lab report_2022-23_odd sem', 'https://jssateb.ac.in/assets/Skill%20lab%20Report_2022-23_odd.pdf'),
                  _buildPdfCard('Skill lab report_2022-23_even sem', 'https://jssateb.ac.in/assets/Skill%20lab%20report_2022-23_even.pdf'),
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
