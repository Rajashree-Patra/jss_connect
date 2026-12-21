import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class InformationScienceDepartmentScreen extends StatefulWidget {
  const InformationScienceDepartmentScreen({super.key});

  @override
  State<InformationScienceDepartmentScreen> createState() => _InformationScienceDepartmentScreenState();
}

class _InformationScienceDepartmentScreenState extends State<InformationScienceDepartmentScreen> {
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

  Widget _buildRobustImage(String basePath) {
    return Image.asset(
      '$basePath.jpeg',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        '$basePath.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, err1, st1) => Image.asset(
          '$basePath.png',
          fit: BoxFit.cover,
          errorBuilder: (context, err2, st2) => Container(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
            child: const Center(
              child: Icon(Icons.image_rounded, size: 40, color: JSSColors.primaryMaroon),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoText(String text) {
    final parts = text.split(':');
    if (parts.length > 1) {
      final heading = '${parts[0]}:';
      final body = parts.sublist(1).join(':');
      return RichText(
        text: TextSpan(
          style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
          children: [
            TextSpan(
              text: heading,
              style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold),
            ),
            TextSpan(text: body),
          ],
        ),
      );
    }
    return Text(
      text,
      style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
    );
  }

  Widget _buildResearchHighlight({required IconData icon, required String title, required String description}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: JSSColors.primaryMaroon, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 11.5,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 1. PROGRAM EDUCATIONAL OBJECTIVES
  Widget _buildPeoSection() {
    return _buildSectionCard(
      title: 'PROGRAM EDUCATIONAL OBJECTIVES',
      icon: Icons.track_changes_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(85), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Objectives :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          for (var peo in [
            ['PEO - 1', 'To demonstrate analytical and technical problem solving abilities.'],
            ['PEO - 2', 'To conversant in the developments of Information Science and Engineering, leading towards the employability and higher studies.'],
            ['PEO - 3', 'To engage in research and development leading to new innovations and products.'],
          ])
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                Padding(padding: const EdgeInsets.all(8), child: Text(peo[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                Padding(padding: const EdgeInsets.all(8), child: Text(peo[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
              ],
            ),
        ],
      ),
    );
  }

  // 2. PROGRAM SPECIFIC OUTCOMES
  Widget _buildPsoSection() {
    return _buildSectionCard(
      title: 'PROGRAM SPECIFIC OUTCOMES',
      icon: Icons.domain_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {0: FixedColumnWidth(85), 1: FlexColumnWidth()},
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Program Specific Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                ],
              ),
              for (var pso in [
                ['PSO-1', 'Apply the appropriate programming constructs for solving engineering problems.'],
                ['PSO-2', 'Adapt to software development methodologies.'],
                ['PSO-3', 'Demonstrate the knowledge towards the domain specific initiatives of Information Science and Engineering.'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(pso[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(pso[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Program Outcomes (POs):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {0: FixedColumnWidth(55), 1: FlexColumnWidth()},
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Program Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                ],
              ),
              for (var po in [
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
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(po[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                    Padding(padding: const EdgeInsets.all(8), child: _buildPoText(po[1])),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // 3. DEPARTMENT ADVISORY BOARD / COMMITTEE
  Widget _buildDabSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
      icon: Icons.group_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The department Academic advisory committee comprises Principal, Head of Department, Senior faculties, one external academician, two members from industry, three alumni members and two student members. The committee will review the academic quality and suggest improvements in the related areas.'),
          const SizedBox(height: 12),
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF5F5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.primaryMaroon.withValues(alpha: 0.4), width: 1.2),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openPdf(context, 'Department Advisory Board / Committee', 'https://jssateb.ac.in/assets/ISE-DAB.pdf'),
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
                        child: const Icon(Icons.picture_as_pdf, size: 20, color: JSSColors.primaryMaroon),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Department Advisory Board / Committee',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(color: JSSColors.primaryMaroon, borderRadius: BorderRadius.circular(4)),
                                  child: const Text('PDF', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'https://jssateb.ac.in/assets/ISE-DAB.pdf',
                              style: TextStyle(fontSize: 10, color: JSSColors.textMuted, fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.visibility, size: 18, color: JSSColors.primaryMaroon),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Program Assessment Committee:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            'Program Assessment Committee – PAC is constituted to assess the academic process of the program.\n\n'
            'The following are the roles of the Program Assessment Committee:\n'
            '1. Assist in framing Course Outcomes and mapping COs to POs / PSOs.\n'
            '2. Contribute in the Teaching Learning Process of the program.\n'
            '3. Suggest the additional assessment techniques other than CIE.\n'
            '4. Verify the course and program attainment process.\n'
            '5. Verify the action plans and their attainment in each course.',
          ),
          const SizedBox(height: 10),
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
              for (var pac in [
                ['1', 'Dr. Nagamani N P (Associate Professor & Head)', 'Chairman'],
                ['2', 'Dr. D V Ashoka (Professor)', 'Member'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[1], style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // 4. INFRASTRUCTURE FACILITY
  Widget _buildInfrastructureSection() {
    return _buildSectionCard(
      title: 'INFRASTRUCTURE FACILITY',
      icon: Icons.home_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfraHighlight(
            icon: Icons.tv_rounded,
            title: 'Smart Classrooms',
            subtitle: 'All classrooms are fully equipped with advanced multimedia projectors for interactive learning.',
          ),
          _buildInfraHighlight(
            icon: Icons.local_library_rounded,
            title: 'Department Library',
            subtitle: 'Well-maintained library with 600+ books & journals for reference by staff and students.',
          ),
          _buildInfraHighlight(
            icon: Icons.computer_rounded,
            title: 'Advanced Computer Labs',
            subtitle: '5 dedicated labs equipped with latest systems, printers, and scanners.',
          ),
          _buildInfraHighlight(
            icon: Icons.settings_applications_rounded,
            title: 'Operating Systems & Connectivity',
            subtitle: 'All lab systems operate on Windows and Linux operating systems with high-speed Internet connectivity.',
          ),
          const SizedBox(height: 6),
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF5F5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.primaryMaroon.withValues(alpha: 0.4), width: 1.2),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PdfViewerPage(title: 'Details of Lab facilities', pdfUrl: 'https://jssateb.ac.in/assets/ISE-%20Lab-%20details.pdf'))),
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
                        child: const Icon(Icons.picture_as_pdf, size: 20, color: JSSColors.primaryMaroon),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Details of Lab facilities',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(color: JSSColors.primaryMaroon, borderRadius: BorderRadius.circular(4)),
                                  child: const Text('PDF', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'https://jssateb.ac.in/assets/ISE-%20Lab-%20details.pdf',
                              style: TextStyle(fontSize: 10, color: JSSColors.textMuted, fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.visibility, size: 18, color: JSSColors.primaryMaroon),
                    ],
                  ),
                ),
              ),
            ),
          ),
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
                  const Padding(padding: EdgeInsets.all(8), child: Text('IOT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Raspberry Pi 3 Model B, Micro SD Cards 16GB Class 10, High precision atmospheric pressure sensors., Arduino UNO 15 boards. Node MCU -20 GSM/GPS boards-3 PIR-20, Accelerometer.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('NVDIA GPU', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('QUADRO P5000 GPU, S/N: 0324316193781 MN: 699-5G413-0500-100K.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Class Room:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          _buildTextContent('Department has 8 spacious class rooms with adequate seating capacity. Each class room is provided with Computer system, LCD Projector with screen facility for Audio/ Visual purpose. In addition Green glass board and Podium are provided in each class rooms.'),
          const SizedBox(height: 14),
          const Text('Department Library:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildLibrarySection(),
        ],
      ),
    );
  }

  Widget _buildLibrarySection() {
    final subjects = [
      'Computer Concepts & C Programming',
      'Data Structures with C/C++',
      'Mathematics',
      'Computer Organization',
      'Discrete Mathematical Structures',
      'Design & Analysis of Algorithms',
      'Operating Systems',
      'Analog & Digital Electronics',
      'Microprocessors',
      'Database Management Systems',
      'Programming in C/C++ (Yeshwanth Kanetkar)',
      'Programming in JAVA',
      'Web Technologies',
      'Python Programming',
      'Operations Research',
      'Computer Graphics',
      'Decision Support Systems',
      'Supply Chain Management',
      'File Structures',
      'Unix Programming',
      'Network Security',
      'Object Oriented Concepts & Programming',
      'Computer Networks',
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Department Library (Room A216)',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
          ),
          const SizedBox(height: 8),
          const Text(
            'Located on the second floor (Room A216) with an area of 38 Sq.Mts. The library has a collection of around 600 books contributed by the central library, faculty, and students. It features a seating capacity of 20, a projector, and a whiteboard for discussions.',
            style: TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.4, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Icon(Icons.access_time_rounded, size: 14, color: JSSColors.primaryMaroon),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Hours: 9:00 AM – 4:45 PM (Mon–Fri) | 9:00 AM – 1:00 PM (Sat)',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Available Subject Collection (1st to 8th Semester VTU Syllabus):',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 11.5),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: subjects.map((subj) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              ),
              child: Text(
                subj,
                style: const TextStyle(color: JSSColors.textDark, fontSize: 11, fontWeight: FontWeight.w600),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildInfraHighlight({required IconData icon, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: JSSColors.primaryMaroon, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 11.5,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 5. TEACHING FACULTY
  Widget _buildFacultySection() {
    return _buildSectionCard(
      title: 'TEACHING FACULTY',
      icon: Icons.people_rounded,
      content: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 780),
          child: Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: IntrinsicColumnWidth(),
              2: IntrinsicColumnWidth(),
              3: IntrinsicColumnWidth(),
              4: IntrinsicColumnWidth(),
              5: IntrinsicColumnWidth(),
              6: IntrinsicColumnWidth(),
              7: IntrinsicColumnWidth(),
              8: FlexColumnWidth(1),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Faculty Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Qualification\n(Specialization)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Desig.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('DOJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Assoc.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6), child: Text('Email-Id', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var fac in [
                {
                  'no': '1',
                  'name': 'Dr. D V Ashoka',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Knowledge Engineering)',
                  'desig': 'Professor',
                  'exp': '30',
                  'doj': '02-06-12',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'dvashoka@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Dr. Rekha P.M',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Cloud Computing)',
                  'desig': 'Professor',
                  'exp': '26',
                  'doj': '22-05-02',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'rekhapm@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Dr. Naidila Sadashiv',
                  'qual': 'B.E, M.Tech, Ph.D.\n(Cloud Computing)',
                  'desig': 'Professor',
                  'exp': '23',
                  'doj': '30-09-19',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'naidila@jssateb.ac.in'
                },
                {
                  'no': '4',
                  'name': 'Dr. Sowmya K.N',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Video Forensics, Machine Learning)',
                  'desig': 'Professor',
                  'exp': '20',
                  'doj': '30-07-07',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'sowmyakn@jssateb.ac.in'
                },
                {
                  'no': '5',
                  'name': 'Dr. Nagamani N.P',
                  'qual': 'B.E., M.Tech., Ph.D\n(Cloud Computing)',
                  'desig': 'Associate Professor & Head',
                  'exp': '27',
                  'doj': '31-12-01',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'nagamaninpurohit@jssateb.ac.in'
                },
                {
                  'no': '6',
                  'name': 'Dr. Nethravathi. B',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Computer Networks)',
                  'desig': 'Associate Professor',
                  'exp': '18',
                  'doj': '10-10-05',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'bnethravathi@jssateb.ac.in'
                },
                {
                  'no': '7',
                  'name': 'Dr. Sreenatha.M',
                  'qual': 'B.E, M.Tech, Ph.D.\n(Software Engineering)',
                  'desig': 'Associate Professor',
                  'exp': '19',
                  'doj': '23-7-12',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'srinatham@jssateb.ac.in'
                },
                {
                  'no': '8',
                  'name': 'Dr. Sahana V',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Web Mining)',
                  'desig': 'Associate Professor',
                  'exp': '12',
                  'doj': '05-10-16',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'sahanav@jssateb.ac.in'
                },
                {
                  'no': '9',
                  'name': 'Dr. Supriya B N',
                  'qual': 'B.E., M.Tech., Ph.D.',
                  'desig': 'Associate Professor',
                  'exp': '17',
                  'doj': '15/05/2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'supriyabn@jssateb.ac.in'
                },
                {
                  'no': '10',
                  'name': 'Mrs. Mamatha.G',
                  'qual': 'B.E., M.Tech., (Ph.D.)\n(Parallel Algos., USP)',
                  'desig': 'Assistant Professor',
                  'exp': '26',
                  'doj': '20-09-99',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'mamathag@jssateb.ac.in'
                },
                {
                  'no': '11',
                  'name': 'Mrs. Sudha P.R',
                  'qual': 'B.E., M.Tech., (Ph.D)\n(Cloud Computing)',
                  'desig': 'Assistant Professor',
                  'exp': '20',
                  'doj': '15-06-06',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'sudhapr@jssateb.ac.in'
                },
                {
                  'no': '12',
                  'name': 'Dr. Nagashree S',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Machine Learning, Computer)',
                  'desig': 'Assistant Professor',
                  'exp': '07',
                  'doj': '05-10-16',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'nagashrees@jssateb.ac.in'
                },
                {
                  'no': '13',
                  'name': 'Mrs. Punitha M',
                  'qual': 'B.E., M.Tech., (Ph.D)',
                  'desig': 'Assistant Professor',
                  'exp': '6',
                  'doj': '09-09-19',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'punitham@jssateb.ac.in'
                },
                {
                  'no': '14',
                  'name': 'Ms. Sukrutha C Basappa',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '03',
                  'doj': '06-04-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'sukruthacbasappa@jssateb.ac.in'
                },
                {
                  'no': '15',
                  'name': 'Mrs. Kavya T C',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '12',
                  'doj': '08-05-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'kavyatc@jssateb.ac.in'
                },
                {
                  'no': '16',
                  'name': 'Mrs. Reshma B',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '13',
                  'doj': '11/05/2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'reshmab@jssateb.ac.in'
                },
                {
                  'no': '17',
                  'name': 'Dr. Basamma Umesh Patil',
                  'qual': 'B.E., M.Tech., Ph.D',
                  'desig': 'Assistant Professor',
                  'exp': '13.2',
                  'doj': '06-11-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'patilbu@jssateb.ac.in'
                },
                {
                  'no': '18',
                  'name': 'Mrs. Manasa D S',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '06',
                  'doj': '01-12-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'manasads@jssateb.ac.in'
                },
                {
                  'no': '19',
                  'name': 'Mrs. Deepa Konnur',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '03',
                  'doj': '01-06-2024',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'deepakonnur@jssateb.ac.in'
                },
                {
                  'no': '20',
                  'name': 'Mrs. Pushpalatha V',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '3.5',
                  'doj': '14-10-2024',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'pushpalathav@jssateb.ac.in'
                },
                {
                  'no': '21',
                  'name': 'Mrs. Rashmi B R',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '09',
                  'doj': '03-07-2025',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'rashmibr@jssateb.ac.in'
                },
                {
                  'no': '22',
                  'name': 'Mrs. Kavya S V',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '0',
                  'doj': '03-12-2025',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/ISE-faculty-list.pdf',
                  'email': 'Kavyasv@jssateb.ac.in'
                },
              ])
                TableRow(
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
                        child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                      ),
                    ),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['email']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 6. TECHNICAL STAFF
  Widget _buildTechnicalStaffSection() {
    return _buildSectionCard(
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
              for (var tech in [
                {'no': '1', 'name': 'Mrs. Sowmya G', 'qual': 'B.E-CSE', 'desig': 'Foreman', 'exp': '11', 'email': 'sowmyag@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. Gajendra J', 'qual': 'Diploma-IST', 'desig': 'Instructor', 'exp': '18', 'email': 'gajendraj@jssateb.ac.in'},
                {'no': '3', 'name': 'Mr. Mahendra M', 'qual': 'B.E-CSE', 'desig': 'Instructor', 'exp': '10', 'email': 'mahendram@jssateb.ac.in'},
                {'no': '4', 'name': 'Mr. Manjunatha H S', 'qual': 'B.E-CSE', 'desig': 'Instructor', 'exp': '9', 'email': 'manjunathahs@jssateb.ac.in'},
                {'no': '5', 'name': 'Ms. Sowmya P', 'qual': 'B.E-CSE', 'desig': 'Instructor', 'exp': '8', 'email': 'sowmyap@jssateb.ac.in'},
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(tech['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(tech['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 7. SUPPORTING STAFF
  Widget _buildSupportingStaffSection() {
    return _buildSectionCard(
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
              for (var supp in [
                {'no': '1', 'name': 'Ms. Ramya M', 'qual': 'ITI-COPA', 'desig': 'Lab Helper', 'exp': '19', 'email': 'ramyam@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. Sreedhara D', 'qual': 'ITI-Fitter', 'desig': 'Lab Helper', 'exp': '14', 'email': 'sreedharasd@jssateb.ac.in'},
                {'no': '3', 'name': 'Mr. Mahadevaswamy HV', 'qual': 'SSLC', 'desig': 'Attender', 'exp': '25', 'email': 'mahadevaswamyhv@jssateb.ac.in'},
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(supp['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(supp['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 8. FDPS/CONFERENCES/WORKSHOPS ORGANIZED
  Widget _buildFdpSection() {
    return _buildSectionCard(
      title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
      icon: Icons.event_note_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('FDPs / Conferences / Workshops Organized', 'https://jssateb.ac.in/assets/FDP-Conference-Workshop-Organised.pdf'),
        ],
      ),
    );
  }

  // 9. DEPARTMENT FORUM
  Widget _buildForumSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT FORUM',
      icon: Icons.forum_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8F3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Student Forum "SAMYOG"',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'A student forum named Samyog was established by the Department of Information Science and Engineering in the year 2012. It is a medium through which students express their technical and non-technical ideas through open meetings and discussions.\n\n'
                  '• In 2012 it was restricted to department level in which few technical talks and seminars were conducted.\n'
                  '• In 2013 a state-level conference was conducted under this Samyog banner, where students exchanged knowledge by publishing technical papers in reputed journals.\n'
                  '• From 2015 onwards, a national conference named NCAIT (National Conference for Advancement in Information Technology) was conducted annually until 2020 (conducted virtually in 2020 due to COVID-19 pandemic).',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Scope & Objectives:',
                  style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 12.5),
                ),
                const SizedBox(height: 4),
                const Text(
                  '• Provides opportunity for students to discover hidden talents.\n'
                  '• Gives a platform to exhibit technical, presentation, and communication skills by participating and organizing various events.',
                  style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildPdfCard('Activities Conducted under Department Forum Samyog', 'https://jssateb.ac.in/assets/images/is/ISE_Samyog.pdf'),
        ],
      ),
    );
  }

  // 10. RESEARCH INITIATIVES
  Widget _buildResearchSection() {
    return _buildSectionCard(
      title: 'RESEARCH INITIATIVES',
      icon: Icons.biotech_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'Research Centre of Department of Information Science & Engineering is in Department of Computer Science & Engineering, JSSATEB and was started in the year 2002, with provision for Ph.D. (Full Time / Part Time), Integrated Ph.D. and M.Sc. (Engg.). Since then the research facility is available for research scholars to carry out research in their specific area. Students and research scholars are encouraged to take up interdisciplinary research in various domains like Artificial Intelligence, Machine Learning, Image Processing, and Cyber Security etc.',
          ),
          const SizedBox(height: 12),
          _buildResearchHighlight(
            icon: Icons.monetization_on_rounded,
            title: 'Funded Projects',
            description: 'The faculty members of the department are involved in carrying out research activities and funding is also sanctioned from various agencies to encourage research.',
          ),
          _buildResearchHighlight(
            icon: Icons.people_alt_rounded,
            title: 'Research Scholars',
            description: 'Both internal and external Research scholars have registered for Ph.D under VTU research centre.',
          ),
          _buildResearchHighlight(
            icon: Icons.work_rounded,
            title: 'Consultancy',
            description: 'The faculty members of the department are also actively involved in consultancy work in addition to their regular academic work. The department undertakes consultancy services both from government and private organizations.',
          ),
          _buildResearchHighlight(
            icon: Icons.menu_book_rounded,
            title: 'Publications',
            description: 'The faculties of the program are actively involved in publication of the technical/research papers in various National and International journals and conferences.',
          ),
          _buildResearchHighlight(
            icon: Icons.handshake_rounded,
            title: 'Industry Institute Interaction',
            description: 'Our department also organises industry institute interaction for students to give exposure to the outside world and enrich their knowledge.',
          ),
          _buildResearchHighlight(
            icon: Icons.school_rounded,
            title: 'Faculty Pursuing Ph.D.',
            description: 'Faculties are encouraged to do Ph.D and currently seven faculties have registered and are pursuing their Ph.D.',
          ),
          const SizedBox(height: 8),
          _buildPdfCard('Research Guides and Scholars Details', 'https://jssateb.ac.in/assets/Research%20Initiatives.pdf'),
          const SizedBox(height: 14),
          const Text('Industry Institute Interaction:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            '1. M/s Crest Veda TechWorks Solutions India Pvt Ltd, 4th Floor, Khasra no. 316/274(1-0), Village, Saidulajab, Westend Marg, Tehsil, HauzKhas (Mehrauli), New Delhi 110030\n\n'
            '2. M/s Getronics Solutions India Pvt Ltd, 1st floor, Novel office, 332, Timmaiah Rd, off Queens Road, Govindachetty Colony, Vasanthnagar, Bengaluru\n\n'
            '3. M/s TechnoServe India TNS #B-201, Central point, opposite Bawla Masjid, 243-A NM Joshi Marg, Lower Parel(E), Mumbai, India\n\n'
            '4. M/s Zysk Technologies #23/1, 3rd floor, Raj Complex, NGEF layout, Nagarbhavi, Bangalore',
          ),
          const SizedBox(height: 12),
          _buildPdfCard('Updated Active MoUs of 2025', 'https://jssateb.ac.in/assets/Updated%20Active%20MoUs%20of%202025.pdf'),
          const SizedBox(height: 16),
          const Text('Completed Funded Project Details:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FlexColumnWidth(2),
                  2: FixedColumnWidth(110),
                  3: FixedColumnWidth(80),
                  4: FixedColumnWidth(100),
                  5: FixedColumnWidth(85),
                  6: FixedColumnWidth(75),
                  7: FixedColumnWidth(85),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Project Title', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Principal Investigator', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Duration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Funding Agency', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Amount', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Action', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Date of Sanction', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Design for verification for complex chip designs.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Dr. Swarnajyothi L', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('4 Years', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('RPS-AICTE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('9,00,000/-', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Completed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green), textAlign: TextAlign.center)),
                      const Padding(padding: EdgeInsets.all(8), child: Text('24-01-2012', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Consultancy Details:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FlexColumnWidth(1.5),
                  2: FixedColumnWidth(100),
                  3: FixedColumnWidth(75),
                  4: FlexColumnWidth(2),
                  5: FixedColumnWidth(85),
                  6: FixedColumnWidth(75),
                  7: FixedColumnWidth(85),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Work Title', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Investigators', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Duration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Client Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Amount', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Action', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Date of Sanction', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Areapedia', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Mr. Anil B C', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('1 Year', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('M/s. INTARCS Technologies Pvt Ltd. Global Village Tech park, Mysore road, Bengaluru-560059, India', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('1,20,000', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                      const Padding(padding: EdgeInsets.all(8), child: Text('Completed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green), textAlign: TextAlign.center)),
                      const Padding(padding: EdgeInsets.all(8), child: Text('2019', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 11. PLACEMENTS
  Widget _buildPlacementsSection() {
    return _buildSectionCard(
      title: 'PLACEMENTS',
      icon: Icons.trending_up_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'Department has a good placement record with an average placement percentage of 82%. The department organizes placement training programs in both soft skills and domain specific skills. Many of the students are placed in core companies like Accenture, TCS, Infosys, Wipro, Tech Mahindra, Mindtree with good salary packages.',
          ),
          const SizedBox(height: 14),
          const Text('Placement Statistics (Year Wise):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(160),
                  1: FixedColumnWidth(75),
                  2: FixedColumnWidth(75),
                  3: FixedColumnWidth(75),
                  4: FixedColumnWidth(75),
                  5: FixedColumnWidth(75),
                  6: FixedColumnWidth(75),
                  7: FixedColumnWidth(75),
                  8: FixedColumnWidth(75),
                  9: FixedColumnWidth(75),
                  10: FixedColumnWidth(75),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('Particulars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('2025-26', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2024-25', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2023-24', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2022-23', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2021-22', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2020-21', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2019-20', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2018-19', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2017-18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2016-17', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['206', '137', '126', '136', '138', '85', '82', '70', '79', '71'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students placed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['33(On Going)', '62', '52', '87', '99', '61', '63', '50', '46', '50'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('Higher studies', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['--', '07', '06', '07', '08', '09', '05', '08', '08', '10'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Placement Details (Year Wise)', 'https://jssateb.ac.in/assets/Placements.pdf'),
        ],
      ),
    );
  }

  // 12. EXTRA-CURRICULAR ACTIVITIES
  Widget _buildExtraCurricularSection() {
    return _buildSectionCard(
      title: 'EXTRA-CURRICULAR ACTIVITIES',
      icon: Icons.sports_esports_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Students of ISE department have excelled in Extra-curricular activities also. They have participated and won prizes in many inter-college and university levels. They have represented university in various events. The Details of Extra curricular activities listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/ExtraCurricular_Activities.pdf'),
        ],
      ),
    );
  }

  // 13. EVENTS AND SEMINARS / WORKSHOPS
  Widget _buildEventsSection() {
    return _buildSectionCard(
      title: 'EVENTS AND SEMINARS / WORKSHOPS',
      icon: Icons.calendar_today_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Many co-curricular activities like student development programs, workshops, seminars, hackathons are being organized to augment the curriculum delivery and to give exposure in state-of-the-art topics & technologies. This also helps the students to develop interpersonal skills, communication skills, team building & leadership, societal and environmental concern.'),
          const SizedBox(height: 12),
          _buildPdfCard('Events & Seminars / Workshops', 'https://jssateb.ac.in/assets/Events_Seminars_Workshops.pdf'),
        ],
      ),
    );
  }

  // 14. DISTINGUISHED ALUMNI
  Widget _buildAlumniSection() {
    return _buildSectionCard(
      title: 'DISTINGUISHED ALUMNI',
      icon: Icons.school_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Department of ISE has a good alumni base of 2000+. Many of them professionally accomplished and contributed remarkably in professional, entrepreneurial and research segments. They are helping the alma mater by providing technical assistance, training, technical talks, internships and placements. Some of the distinguished alumni are listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Distinguished Alumni Report', 'https://jssateb.ac.in/assets/Distinguished%20Alumni%20ISE.pdf'),
        ],
      ),
    );
  }

  // 15. IEEE ITS
  Widget _buildIeeeItsSection() {
    return _buildSectionCard(
      title: 'IEEE ITS',
      icon: Icons.hub_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('IEEE Intelligent Transportation Systems (ITS) student branch chapter activities and technical events.'),
          const SizedBox(height: 12),
          _buildPdfCard('IEEE ITS', 'https://jssateb.ac.in/assets/IEEE%20ITS.pdf'),
          _buildPdfCard('IEEE ITS Report', 'https://jssateb.ac.in/assets/IEEE%20ITS%20report.pdf'),
        ],
      ),
    );
  }

  // 16. PUBLICATIONS
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.menu_book_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.science_rounded,
            title: 'Research Culture & Vision',
            description: 'Focused, outcome-driven research culture emphasizing innovation, sponsored research, publications, consultancy, and industry collaboration in AI, Data Science, IoT, Cyber Security, and Cloud Computing.',
          ),
          _buildResearchHighlight(
            icon: Icons.school_rounded,
            title: 'Student & Faculty Research Mentorship',
            description: 'Faculty members actively publish in reputed indexed journals, secure funded projects, and file patents while mentoring students to publish papers in peer-reviewed journals and present at National & International Conferences.',
          ),
          const SizedBox(height: 12),
          const Text(
            'Papers published in last Ten years:',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('International Journals', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('International Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('National Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(12), child: Text('196', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('62', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('84', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/Publications.pdf'),
        ],
      ),
    );
  }

  // 17. NCAIT
  Widget _buildNcaitSection() {
    return _buildSectionCard(
      title: 'NCAIT',
      icon: Icons.article_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.event_seat_rounded,
            title: 'National Academic Platform (Since 2015)',
            description: 'Organized annually by the Department of ISE since 2015, NCAIT brings together researchers, academicians, industry experts, research scholars, and students nationwide.',
          ),
          _buildResearchHighlight(
            icon: Icons.lightbulb_rounded,
            title: 'R&D Forum & Objective',
            description: 'Provides a dynamic forum to discuss innovative ideas and technological advancements in IT while fostering interdisciplinary R&D collaboration and exploring real-world challenges.',
          ),
          _buildResearchHighlight(
            icon: Icons.psychology_rounded,
            title: 'Student Growth & Confidence',
            description: 'Enables students to present papers, demonstrate projects, and showcase posters, receiving constructive feedback from industry experts to boost technical competence and communication skills.',
          ),
          const SizedBox(height: 12),
          const Text('NCAIT Conference Reports:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          _buildPdfCard('NCAIT 2019 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2019.pdf'),
          _buildPdfCard('NCAIT 2020 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2020.pdf'),
          _buildPdfCard('NCAIT 2021 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2021.pdf'),
          _buildPdfCard('NCAIT 2022 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2022.pdf'),
          _buildPdfCard('NCAIT 2023 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2023.pdf'),
          _buildPdfCard('NCAIT 2024 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2024.pdf'),
          _buildPdfCard('NCAIT 2025 Report', 'https://jssateb.ac.in/assets/images/is/NCAIT2025.pdf'),
          _buildPdfCard('NCAIT 2026 Report', 'https://jssateb.ac.in/assets/NCAIT.pdf'),
        ],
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
          'Information Science and Engineering',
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
                        child: const Icon(Icons.dns_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Information Science & Engg.',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block A • UG Program',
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
                            'UG Program - NBA Accredited for 01.07.2020 to 30.06.2023 (Previous: 2007 & 2017)',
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

            // Department Featured Image Card (Block A)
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
                  onTap: () => _openImageViewer(context, 'assets/images/ise_img', 'ISE Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildRobustImage('assets/images/ise_img'),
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
                            'Block A • ISE Dept',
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
                          'assets/images/hod_ise.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_ise.png',
                            fit: BoxFit.cover,
                            alignment: const Alignment(0.0, -0.4),
                            errorBuilder: (context, err1, st1) => Image.asset(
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
                              'Dr. Nagamani N.P',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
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
                            Text('hodise@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9980202664', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department of Information Science and Engineering aspire to produce outstanding computer professionals with strong ethical values and are empowered to reshape the Nation through innovative technology solutions, leadership and a commitment to societal impact. Experiential learning in the department offers students a dynamic environment to develop creative solutions for real world problems, preparing them for future challenges and success. According to our former president Dr. APJ Abdul Kalam “Growth of India depends on proper grooming and nurturing of the young minds with their dreams kept high and alive”. This is well taken care by our extremely dedicated faculty. The faculties not only excel in teaching, but also in research, mentorship providing a transformative educational experience that fosters intellectual growth, creativity and professional development.”',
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

            // Department Overview Card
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
                    '• Established in 1999 with a current intake of 180 students, strengthened by well-qualified faculty members emphasizing overall student growth with cutting-edge technology.\n\n'
                    '• Features excellent infrastructure with well-equipped laboratories, classrooms, and a departmental library.\n\n'
                    '• Student forum "SAMYOG" empowers students to take part in co-curricular activities (projects, paper presentations, coding) and extra-curricular activities (NSS, sports, technical magazines).\n\n'
                    '• Active self-initiated outreach activities including YODHA, book donation camps, medical camps (blood donation, eye testing, dental, Ayurvedic).\n\n'
                    '• Strong industry interaction through MoUs, industrial visits, guest lectures, and workshops in emerging technologies.\n\n'
                    '• Excellent placement record in Fortune 500 companies and high performance in competitive exams (GATE, GRE, GMAT, CAT) with alumni in top global universities.',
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
                    'To emerge as a centre of academic excellence, by producing competent professionals to meet the global challenges in the field of Information Science and Technology.',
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
                    '1. Prepare competent professionals to meet the advancements in the industry and academia by imparting quality technical education.\n\n'
                    '2. Enrich the technical ability of students to face the world with confidence, commitment and team-work.\n\n'
                    '3. Inculcate and practice strong techno-ethical values.',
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

            // 17 Sub-Sections
            _buildPeoSection(),
            _buildPsoSection(),
            _buildDabSection(),
            _buildInfrastructureSection(),
            _buildFacultySection(),
            _buildTechnicalStaffSection(),
            _buildSupportingStaffSection(),
            _buildFdpSection(),
            _buildForumSection(),
            _buildResearchSection(),
            _buildPlacementsSection(),
            _buildExtraCurricularSection(),
            _buildEventsSection(),
            _buildAlumniSection(),
            _buildIeeeItsSection(),
            _buildPublicationsSection(),
            _buildNcaitSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
