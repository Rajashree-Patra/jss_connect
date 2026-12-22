import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class MathematicsDepartmentScreen extends StatefulWidget {
  const MathematicsDepartmentScreen({super.key});

  @override
  State<MathematicsDepartmentScreen> createState() => _MathematicsDepartmentScreenState();
}

class _MathematicsDepartmentScreenState extends State<MathematicsDepartmentScreen> {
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
          'Mathematics Department',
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
                        child: const Icon(Icons.calculate_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Mathematics Department',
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

            // Department Featured Image Card (mathsimg.jpeg / mathsimg.jpg)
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
                  onTap: () => _openImageViewer(context, 'assets/images/mathsimg.jpeg', 'Mathematics Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/mathsimg.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/mathsimg.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, err, st) => Container(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.calculate_rounded, size: 42, color: JSSColors.primaryMaroon),
                                  SizedBox(height: 6),
                                  Text('Save image as: mathsimg.jpeg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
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
                            'Block A • Mathematics Dept',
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
                          'assets/images/hod_maths.jpg',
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
                              'Dr. C V Vinay',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 15,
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
                            Text('hodmaths@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9844191323', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department has 8 qualified and experienced faculties of which six are doctorates and two are pursuing their Ph.D, which forms the backbone of the department. The result of the Mathematics subjects is consistently good and attains a success rate of 80% and above in the university examinations.\n\n'
                    'The faculty members are guiding research students leading to Ph.D degree in Visvesvaraya Technological University (VTU) Belagavi, and have published more than 100 papers in National/International journals and conferences. The thrust areas of research are in Fluid Mechanics, Analysis, Complex Analysis, Number theory etc. The faculty members are upgrading their knowledge in their respective domains by enrolling to NPTEL courses, Coursera, attending faculty development programs, seminars, workshops and by delivering guest lectures, presenting papers in the National/International conferences.\n\n'
                    'The students are abreast about the latest developments and real-world applications of the concepts learnt in their curriculum. Few interested UG students are also involved in research under their guidance leading to publication. The department has organized Guest lecturers on topics like Numerical Methods, Fourier series and Transforms, Vedic Mathematics, Modeling and IQ development for the benefit of students by eminent speakers from reputed institutions such as Tata Institute of Fundamental Research (TIFR) and Indian Institute of Science (IISc). The department has conducted a two days’ workshop on Wavelets in collaboration with dept of E & IE and one day National Symposium on Numerical Methods and its Applications in Research on 4th July 2018 under the umbrella of centre for interdisciplinary research.”',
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
                    '• Highly focussed on imparting quality education and supporting core engineering departments in teaching mathematics for both UG and PG students.\n\n'
                    '• Plays a vital role in shaping the mathematical thinking and rationality of engineering students to meet global challenges.',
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
                    'To be one of the best departments in providing the quality education in Science and Engineering.',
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
                    '1. To inspire students to gain in depth knowledge in Mathematics for engineering applications.\n\n'
                    '2. To establish the centre of excellence in pure and applied Mathematics involved in research.',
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
                  _buildTextContent('The department Academic advisory committee comprises HOD, two external academician, two alumni and one student member. The committee will review the academic quality and suggest improvements in the related areas.'),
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
                          'name': 'Dr. P Mallu\nPrincipal,\nJSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in Ph No: 9480057349',
                          'cat': 'Internal Academician Chairman'
                        },
                        {
                          'sl': '2',
                          'name': 'Dr. C V Vinay\nProfessor & HOD\nDepartment of Mathematics,\nJSS Academy of Technical Education, Bengaluru,\nE-mail: hodmaths@jssateb.ac.in, Ph No: 9844191323.',
                          'cat': 'Internal Academician Convener'
                        },
                        {
                          'sl': '3',
                          'name': 'Dr. Chandrashekhar D V\nProfessor and HOD Department of Mathematics,\nVivekananda Institute of Technology, Bengaluru\nE-mail: dvchandru@gmail.com Ph No: 9448394326',
                          'cat': 'External Academician Member'
                        },
                        {
                          'sl': '4',
                          'name': 'Dr. Veerappa Gowda\nProfessor TIFR, Bengaluru\nE-mail: gowda@math.tifrbng.res.in Ph No: 9740818971',
                          'cat': 'External Academician Member'
                        },
                        {
                          'sl': '5',
                          'name': 'Mr. Manthan Prasad\nHarman International Pvt Ltd, Bengaluru,\nE-mail: manu1662002@gmail.com Ph No: 9108660890',
                          'cat': 'Alumni'
                        },
                        {
                          'sl': '6',
                          'name': 'Mr. Rahul R\nResp Financial Capital, Bengaluru\nE-mail: rahul10r2002@gmail.com Ph No: 7019008010',
                          'cat': 'Alumni'
                        },
                        {
                          'sl': '7',
                          'name': 'Ms. K M Sanjana\n2nd Year Student,\nDepartment of CSE College: JSSATE Bengaluru,\nE-mail: sanjukm0307@gmail.com Ph No: 8147040968',
                          'cat': 'Student'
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
                        {'no': '1', 'name': 'Dr. C V Vinay', 'desig': 'Professor & Head', 'role': 'Chairman'},
                        {'no': '2', 'name': 'Dr. K M Nagaraja', 'desig': 'Associate Professor', 'role': 'Member'},
                        {'no': '3', 'name': 'Dr. B Umadevi', 'desig': 'Assistant Professor', 'role': 'Member'},
                        {'no': '4', 'name': 'Dr. Girish N', 'desig': 'Assistant Professor', 'role': 'Convener'},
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
              content: _buildTextContent(
                '• All the faculty members are provided desktops with internet connection to carry out academic work and also their research work. One Printer is available in the department.\n\n'
                '• Department Library: Department library has text books and reference books catering to the needs of students prescribed from Visvesvaraya Technological University (VTU), Belagavi. Certain books pertaining to the research and application oriented are also available in the library.',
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
                          'name': 'Dr. C V Vinay',
                          'qual': 'M.Sc., Ph.D\n(Fluid Dynamics)',
                          'desig': 'Professor & Head',
                          'exp': '29',
                          'doj': '20-11-1997',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr._C_V_Vinay.pdf',
                          'email': 'hodmaths@jssateb.ac.in'
                        },
                        {
                          'no': '2',
                          'name': 'Dr. K M Nagaraja',
                          'qual': 'M.Sc., Ph.D\n(Mathematical Analysis)',
                          'desig': 'Associate Professor',
                          'exp': '29',
                          'doj': '03-01-2012',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr_K_M_Nagaraja.pdf',
                          'email': 'kmnagaraja@jssateb.ac.in'
                        },
                        {
                          'no': '3',
                          'name': 'Dr. Shalini M Patil',
                          'qual': 'M.Sc, M.Phil, Ph.D\n(Fluid Dynamics)',
                          'desig': 'Assistant Professor',
                          'exp': '27',
                          'doj': '10-10-2005',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr_Shalini_M_Patil.pdf',
                          'email': 'shalinimpatil@jssateb.ac.in'
                        },
                        {
                          'no': '4',
                          'name': 'Dr. B Umadevi',
                          'qual': 'M.Sc., B.Ed., M.Phil., Ph.D\n(Bio Fluid Mechanics)',
                          'desig': 'Assistant Professor',
                          'exp': '27',
                          'doj': '07-04-2006',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr_Umadevi_B%202025.pdf',
                          'email': 'bumadevi@jssateb.ac.in'
                        },
                        {
                          'no': '5',
                          'name': 'Dr. Girish N',
                          'qual': 'M.Sc., M.Phil., Ph.D\n(Fluid Dynamics)',
                          'desig': 'Assistant Professor',
                          'exp': '21',
                          'doj': '20-08-2010',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr_Girish_N.pdf',
                          'email': 'girishn@jssateb.ac.in'
                        },
                        {
                          'no': '6',
                          'name': 'Dr. Nandini P',
                          'qual': 'M.Sc, B.Ed, Ph.D\n(Complex Analysis)',
                          'desig': 'Assistant Professor',
                          'exp': '17',
                          'doj': '29-08-2018',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Dr_P_Nandini.pdf',
                          'email': 'nandinip@jssateb.ac.in'
                        },
                        {
                          'no': '7',
                          'name': 'Mrs. Dhanya P',
                          'qual': 'M.Sc.(Ph.D)\n(Number theory)',
                          'desig': 'Assistant Professor',
                          'exp': '08',
                          'doj': '29-08-2018',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Ms_Dhanya_P.pdf',
                          'email': 'dhanyap@jssateb.ac.in'
                        },
                        {
                          'no': '8',
                          'name': 'Mrs. Roopini R',
                          'qual': 'M.Sc., B.Ed.,',
                          'desig': 'Assistant Professor',
                          'exp': '04',
                          'doj': '06-12-2025',
                          'assoc': 'Regular',
                          'pdf': 'https://jssateb.ac.in/assets/JSSATEB_MATHS_Profile_Roopini_R.pdf',
                          'email': 'roopinir@jssateb.ac.in'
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

            // 5. RESEARCH INITIATIVES
            _buildSectionCard(
              title: 'RESEARCH INITIATIVES',
              icon: Icons.biotech_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Department of Mathematics is established in the year 1997 and is recognized as VTU Research Centre in the year 2016 with provision for Ph.D. (Full Time / Part Time). Since then, the research facility is available for research scholars to carry out research in their specific area.\n\n'
                    'Students and research scholars are encouraged to take up interdisciplinary research in various domains like Fluid Mechanics, Mathematical Analysis, Bio-Fluid Mechanics, Complex Analysis, Number and Graph theory etc. Four faculty members are guiding Ph.D. students in the above said fields and three students have been awarded doctoral degree under VTU.\n\n'
                    'Two of our faculty members are guides in other universities and have guided seven scholars for their Ph.D and six scholars are pursuing their research under VTU. Doctoral committee meetings and Open Seminars for Research Scholars will be conducted at regular intervals to assess their Research progress.',
                  ),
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
                        ['1', 'Dr. C. V. Vinay', 'Fluid Dynamics'],
                        ['2', 'Dr. K. M. Nagaraja', 'Mathematical Analysis'],
                        ['3', 'Dr. Shalini M Patil', 'Fluid Dynamics'],
                        ['4', 'Dr. B. Umadevi', 'Bio Fluid Mechanics'],
                        ['5', 'Dr. Girish N', 'Fluid Dynamics'],
                        ['6', 'Dr. Nandini P', 'Complex Analysis'],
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
                  const SizedBox(height: 14),
                  _buildPdfCard('Research guide, guiding, guideship details', 'https://jssateb.ac.in/assets/Research%20guide,%20guiding,%20guideship%20details%20maths.pdf'),
                ],
              ),
            ),

            // 6. INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING (Proper Auto-Fitting Table)
            _buildSectionCard(
              title: 'INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING',
              icon: Icons.lightbulb_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Online classes are conducted using pen tabs, by creating classroom like environment. Online quizzes are conducted to evaluate student’s knowledge.\n\nThe following faculties have undergone courses through NPTEL:'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(35),
                      1: FlexColumnWidth(1.3),
                      2: FlexColumnWidth(2.2),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('Faculty', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Area', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        ['1', 'Dr. C V Vinay', 'Laplace Transform, Matrix Analysis with Applications'],
                        ['2', 'Dr. K M Nagaraja', 'Matrix Analysis with Applications'],
                        ['3', 'Dr. Shalini M Patil', 'Essential Mathematics for Machine Learning, Matrix Analysis with Applications'],
                        ['4', 'Dr. B Umadevi', 'Descriptive statistics using R programming, Introduction to R software, Non-Parametric Statistical Tests, Matrix analysis with applications, Introduction to Probability, Data Science for Engineers'],
                        ['5', 'Dr. Girish N', 'Effective Engineering Teaching in Practice, Fundamentals of Convective Heat Transfer, Numerical Methods: Finite difference approach, Mathematical Methods for Boundary Value Problems, MATLAB Programming for Numerical Computation, Matrix Solver, Public Speaking'],
                        ['6', 'Mrs. Nandini P', 'Matrix analysis with applications, Advanced Engineering Mathematics, Graph theory'],
                        ['7', 'Mrs. Dhanya P', 'Introduction to abstract and linear algebra'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.35))),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 7. EVENTS AND SEMINARS
            _buildSectionCard(
              title: 'EVENTS AND SEMINARS',
              icon: Icons.event_note_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Event & Seminars Details', 'https://jssateb.ac.in/assets/Events,%20Seminars%20and%20Workshops_Mathematics%202026.pdf'),
                ],
              ),
            ),

            // 8. PUBLICATIONS
            _buildSectionCard(
              title: 'PUBLICATIONS',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 90+ Articles in Journals / Conferences. Some of the quality publications are listed here.'),
                  const SizedBox(height: 12),
                  const Text('Papers published in last Five years:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 8),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('International Journals', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('International Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          Padding(padding: const EdgeInsets.all(10), child: Text('52', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                          Padding(padding: const EdgeInsets.all(10), child: Text('03', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 15), textAlign: TextAlign.center)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/Publication%20Details%20Maths.pdf'),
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
