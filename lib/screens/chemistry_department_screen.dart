import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ChemistryDepartmentScreen extends StatefulWidget {
  const ChemistryDepartmentScreen({super.key});

  @override
  State<ChemistryDepartmentScreen> createState() => _ChemistryDepartmentScreenState();
}

class _ChemistryDepartmentScreenState extends State<ChemistryDepartmentScreen> {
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

  Widget _buildRobustGalleryImage(String basePath) {
    return Image.asset(
      '$basePath.png',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        '$basePath.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, err1, st1) => Image.asset(
          '$basePath.jpeg',
          fit: BoxFit.cover,
          errorBuilder: (context, err2, st2) => Container(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
            child: const Center(
              child: Icon(Icons.image_rounded, size: 32, color: JSSColors.primaryMaroon),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryItem(BuildContext context, String basePath, String caption) {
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
          onTap: () => _openImageViewer(context, '$basePath.png', caption),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildRobustGalleryImage(basePath),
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

  // 1. PROGRAM OUTCOMES
  Widget _buildProgramOutcomesSection() {
    return _buildSectionCard(
      title: 'PROGRAM OUTCOMES',
      icon: Icons.track_changes_rounded,
      content: Table(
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
                Padding(padding: const EdgeInsets.all(8), child: Text(po[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
              ],
            ),
        ],
      ),
    );
  }

  // 2. DEPARTMENT ADVISORY BOARD / COMMITTEE
  Widget _buildDabSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
      icon: Icons.group_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The Department academic advisory committee comprises of the Principal, HOD, Senior Faculty and external academicians. The committee will review the academic quality and suggests improvements in the related areas.'),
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
              for (var member in [
                ['1', 'Dr. P Mallu\nPrincipal, JSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in, Ph No: 9480057349', 'Chairman'],
                ['2', 'Dr. B Mahesh\nProfessor of Chemistry & Dean-Research\nDepartment of Chemistry, JSSATEB\nE-mail: deanresearch@jssateb.ac.in', 'Advisor'],
                ['3', 'Dr. Roopashree B\nAssociate Professor & Head\nDepartment of Chemistry, JSSATEB\nE-mail: hodchemistry@jssateb.ac.in, Ph No: 9449030329', 'Convener'],
                ['4', 'Dr. C Shivakumara\nPrincipal Research Scientist, Solid state and structural Chemistry Unit, IISC, Bengaluru\nE-mail: shiva@iisc.ac.in', 'Member'],
                ['5', 'Dr. Praveen T K\nProfessor & Head, Dept. of Pharmacology, JSSCP OOTY\nE-mail: praveentk@jssuni.edu.in', 'Member'],
                ['6', 'Dr. P Mallu\nProfessor & Head, Dean Science, JSS Science & Technology University, Mysuru\nE-mail: drmallu66@gmail.com', 'Member'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(member[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(member[1], style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(member[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Program Assessment Committee:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            'Program Assessment Committee – PAC is constituted to assess the academic process of the program.\n\n'
            'The following are the roles of the Program Assessment Committee:\n'
            '1. Assist in framing Course Outcomes and mapping COs to POs / PSOs.\n'
            '2. Contribute in the Teaching Learning Process of the program.\n'
            '3. Suggest the additional assessment techniques other than CIE.\n'
            '4. Verify the course and program attainment process.\n'
            '5. Verify the action plans and their attainment in each course.\n\n'
            'PAC comprises: HOD as the chairman, Four Faculty members as members and one convener.',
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
                ['1', 'Dr. B Mahesh (Dean-Research & Professor of chemistry)', 'Member'],
                ['2', 'Dr. Roopashree B (Associate Professor & Head)', 'Chairman'],
                ['3', 'Dr. Kathyayani D (Assistant Professor)', 'Member'],
                ['4', 'Dr. Puneetha J (Assistant Professor)', 'Member'],
                ['5', 'Dr. Chamaraja N. A (Assistant Professor)', 'Convener'],
                ['6', 'Mrs. Bindhu S (Assistant Professor)', 'Member'],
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

  // 3. INFRASTRUCTURE AND FACILITIES
  Widget _buildInfrastructureSection() {
    return _buildSectionCard(
      title: 'INFRASTRUCTURE AND FACILITIES',
      icon: Icons.home_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Details on Lab facilities:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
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
                  const Padding(padding: EdgeInsets.all(8), child: Text('Engineering Chemistry Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('De-ionizer plant, Distillation unit, Flame Photometers, Photoelectric colorimeter, Digital pH meters, Shimadzu electronic weighing balance, conductivity meters, Oil vacuum pump.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('Research Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('FTIR spectrophotometer, UV-Visible Spectrophotometer, Gas Chromatograph, Density Hydrometers, Viscosity bath and Viscometers, Pensky Martens closed cup apparatus, Copper strip corrosion test apparatus with digital temperature control–cum-indicator, Digital Potentiometer (MV titrator), Oil centrifuge, Karl Fisher Moisture analyzer digital automatic, Hot Air Oven, Muffle Furnace, Rota vapor + High-pressure vacuum pump + Chiller, Refrigerator, Geared stirrers, UV-viewing cabinet, Deep Freezer, Soxhlet extractors, and Ultrasound Sonicator.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
            ],
          ),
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
              _buildGalleryItem(context, 'assets/images/chem_eng_chemistry_lab_1', 'Engineering Chemistry Lab (1)'),
              _buildGalleryItem(context, 'assets/images/chem_eng_chemistry_lab_2', 'Engineering Chemistry Lab (2)'),
              _buildGalleryItem(context, 'assets/images/chem_eng_chemistry_lab_3', 'Engineering Chemistry Lab (3)'),
              _buildGalleryItem(context, 'assets/images/chem_research_lab_1', 'Research Lab (1)'),
              _buildGalleryItem(context, 'assets/images/chem_research_lab_2', 'Research Lab (2)'),
              _buildGalleryItem(context, 'assets/images/chem_research_lab_3', 'Research Lab (3)'),
              _buildGalleryItem(context, 'assets/images/chem_research_lab_4', 'Research Lab (4)'),
              _buildGalleryItem(context, 'assets/images/chem_research_lab_5', 'Research Lab (5)'),
            ],
          ),
        ],
      ),
    );
  }

  // 4. TEACHING FACULTY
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
              for (var fac in [
                {
                  'no': '1',
                  'name': 'Dr. B Mahesh',
                  'qual': 'M.Sc., Ph.D.\n(Synthetic Organic Chemistry)',
                  'desig': 'Dean Research & Professor',
                  'exp': '27',
                  'doj': '28-10-2005',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_BM_detail-Biodata.pdf',
                  'email': 'bmahesh@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Dr. Roopashree B',
                  'qual': 'M.Sc., Ph.D.\n(Co-ordination and Bio-Inorganic Chemistry)',
                  'desig': 'Associate Professor & Head',
                  'exp': '28',
                  'doj': '01-06-1998',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_BR_detail-Biodata.pdf',
                  'email': 'roopashreeb@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Dr. Kathyayani D',
                  'qual': 'M.Sc, Ph.D.\n(Peptide synthesis)',
                  'desig': 'Assistant Professor',
                  'exp': '16',
                  'doj': '17-02-2010',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_DK_detail-Biodata.pdf',
                  'email': 'kathyayanid@jssateb.ac.in'
                },
                {
                  'no': '4',
                  'name': 'Dr. Puneetha J',
                  'qual': 'M.Sc., Ph.D.\n(Nanomaterial synthesis for Environmental remediation)',
                  'desig': 'Assistant Professor',
                  'exp': '16',
                  'doj': '26-12-2011',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_PJ_detail-Biodata.pdf',
                  'email': 'puneethaj@jssateb.ac.in'
                },
                {
                  'no': '5',
                  'name': 'Dr. N A Chamaraja',
                  'qual': 'M.Sc., Ph.D.\n(Analytical Chemistry)',
                  'desig': 'Assistant Professor',
                  'exp': '17',
                  'doj': '03-08-2018',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_NAC_detail-Biodata.pdf',
                  'email': 'chamarajana@jssateb.ac.in'
                },
                {
                  'no': '6',
                  'name': 'Mrs. Bindhu S',
                  'qual': 'M.Sc.,(Ph.D.)\n(Polymer Science)',
                  'desig': 'Assistant Professor',
                  'exp': '5',
                  'doj': '04-03-2022',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATE-CHE_BS_detail-Biodata.pdf',
                  'email': 'bindhus@jssateb.ac.in'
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

  // 5. TECHNICAL STAFF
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
                {'no': '1', 'name': 'Basavaraju B.R', 'qual': 'MSc., (Chemistry), PGDCA', 'desig': 'Lab Instructor', 'exp': '27', 'email': 'basavarajubr@gmail.com'},
                {'no': '2', 'name': 'Mr. Manjunatha', 'qual': 'DME', 'desig': 'Lab Instructor', 'exp': '16', 'email': 'manjubguppe@gmail.com'},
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

  // 6. SUPPORTING STAFF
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
                {'no': '1', 'name': 'Suresha C.S.', 'qual': 'B.A., B.Lib.', 'desig': 'Lab Helper', 'exp': '14', 'email': 'sureshsiddappa@gmail.com'},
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

  Widget _buildAwardCard({required String title, required String recipient, required String details}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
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
            children: [
              const Icon(Icons.military_tech_rounded, size: 16, color: JSSColors.primaryMaroon),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
          if (recipient.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(recipient, style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold)),
          ],
          const SizedBox(height: 4),
          Text(
            details,
            style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.35),
          ),
        ],
      ),
    );
  }

  // 7. RESEARCH INITIATIVES
  Widget _buildResearchSection() {
    return _buildSectionCard(
      title: 'RESEARCH INITIATIVES',
      icon: Icons.biotech_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'Department has an R&D center recognized by VTU, Belagavi in the year 2016 with provision for Ph.D. (Full Time / Part-Time). The faculty are involved both in teaching as well as research and have published research papers in various national and international journals.\n\n'
            'At present, three faculty members are guiding the students for a Ph.D. degree and two funded projects have been completed successfully. Students and research scholars are encouraged to take up interdisciplinary research in various domains.',
          ),
          const SizedBox(height: 14),
          const Text('Awards & Achievements:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          _buildAwardCard(
            title: 'Bronze Medal for Excellence in Research and Innovation',
            recipient: 'Chirantana Rasayana Sanstha, Kolkata, India',
            details: 'Awarded on July 8, 2026, at Saurashtra University, Gujarat.',
          ),
          _buildAwardCard(
            title: '“Prof. M Mohisn Qureshi Award-2024”',
            recipient: 'Dr. N A Chamaraja (Asst. Professor of Chemistry)',
            details: 'Awarded under Analytical and Environmental Chemistry Section by Indian Council of Chemists for best oral presentation in the 43rd annual conference held at Pune from 26-28 Dec. 2024.',
          ),
          _buildAwardCard(
            title: '“Silver Medal” – InnoWings 2024',
            recipient: 'Dr. Kathyayani D and Dr. Mahesh B',
            details: 'For project titled "Insights into the physicochemical characteristics and miscibility of chitosan/polypeptide blends: Promising material for wound healing" under "Healthy Society" category at annual International Exhibition of Inventions and Technology InnoWings on June 06-07, 2024, at Lublin University, Poland.',
          ),
          _buildAwardCard(
            title: '“Silver Medal” – InnoWings 2023',
            recipient: 'Dr. Mahesh B and Dr. Kathyayani D',
            details: 'For project titled "Design of innovative wound healing materials from synthetic polypeptides with Collagen" under "Healthy Society" category at annual International Exhibition of Inventions and Technology InnoWings on June 15-16, 2023, at Lublin University, Poland.',
          ),
          _buildAwardCard(
            title: 'VGST Funded Research Project (Rs. 30 Lakhs)',
            recipient: 'Dr. Mahesh B (2015-18)',
            details: 'Sanctioned by Government of Karnataka under scheme CISEE (GRD-326) for “Establishment of R & D facilities for the synthesis, characterization, and study on applications of protein-based polymers” (Completed successfully).',
          ),
          _buildAwardCard(
            title: 'DST Funded Research Project (Rs. 19.2 Lakhs)',
            recipient: 'Dr. A Rathna (Ref No. DST/TSG/AF/2008/54)',
            details: 'Sanctioned by Department of Science & Technology, New Delhi for “Development of laboratory testing facility for bio-diesel production centre” (Completed successfully).',
          ),
          _buildAwardCard(
            title: '“Best Paper Award” (II Prize)',
            recipient: 'Dr. Roopashree B (Jan 3-4, 2014)',
            details: 'Received for research paper entitled “Synthesis, characterization and antimicrobial activity of cobalt complexes containing 2(3\'-N-Salicylidinephenyl) benzimidazole” (oral presentation) at Recent trends in Chemical Research, SJCE, Mysuru.',
          ),
          const SizedBox(height: 14),
          const Text('Ph.D. Awarded Research Scholars:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FixedColumnWidth(110),
                  2: FixedColumnWidth(130),
                  3: FlexColumnWidth(2),
                  4: FixedColumnWidth(80),
                  5: FixedColumnWidth(70),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Research Scholar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Title', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('University', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Year', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  for (var row in [
                    ['1', 'Dr. B Mahesh', 'Nanjundaswamy G.S', 'Synthesis, characterization and miscibility studies of some selected peptides with other polymers.', 'VTU', '2020'],
                    ['2', 'Dr. B Mahesh', 'Kathyayani D', 'Synthesis and characterization of polypeptides: Examination on the miscibility of their blends with commercially available polymers for therapeutic applications', 'VTU', '2023'],
                    ['3', 'Dr. B Mahesh', 'Kokila N R', 'Phytochemical investigation and pharmacological screening of selected medicinal plants.', 'VTU', '2024'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Research Guides and Areas Available for Ph.D Programs:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(35),
              1: FlexColumnWidth(1.2),
              2: FlexColumnWidth(2),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Research Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Area of Specialization', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var guide in [
                ['1', 'Dr. B Mahesh', 'Synthetic Organic Chemistry, Natural Chemistry, Nano materials, Peptide-based materials'],
                ['2', 'Dr. Roopashree B', 'Coordination chemistry, Bioinorganic Chemistry And Solar cells'],
                ['3', 'Dr. Kathyayani D', 'Polymers And Nanotechnology'],
                ['4', 'Dr. Puneetha J', 'Nanatechnology And Composites'],
                ['5', 'Dr. Chamaraja N A', 'Bio- Analytical Chemistry, Environmental Chemistry, Pharmaceutical Chemistry and Nano chemistry'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('External Research Scholar Pursuing Ph.D under VTU Research Centre, Chemistry Dept.:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FixedColumnWidth(110),
                  2: FixedColumnWidth(120),
                  3: FlexColumnWidth(2),
                  4: FixedColumnWidth(110),
                  5: FixedColumnWidth(120),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Research Scholar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Research Topic', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Registration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                    ],
                  ),
                  for (var ext in [
                    ['1', 'Dr. B Mahesh', 'Lokesh H R', 'Design and synthesis of polypeptide: A study on physicochemical characteristics and their blends with commercially available polymers for wound therapeutic applications.', 'VTU November 2015', 'Comprehensive viva completed'],
                    ['1', 'Dr. B Mahesh', 'Mr. Siddegowda K S', 'A Study on synthesis, Characterization, antimicrobial and electro-catalytic activity of metal oxide Nanoparticles.', 'VTU November 2017', 'Comprehensive viva completed'],
                    ['1', 'Dr. B Mahesh', 'Asha S C', 'Development of Smart food packaging materials.', 'VTU November 2021', 'Comprehensive viva completed'],
                    ['1', 'Dr. B Mahesh\n(Co-Guide)', 'Preethi G', 'Study on Polymer-Metal Complex Composites containing Substituted Benzimidazoles for Optical and Electrical applications', 'VTU December 2017', 'Comprehensive viva completed'],
                    ['2', 'Dr. Roopashree B', 'Preethi G', 'Study on Polymer-Metal Complex Composites containing Substituted Benzimidazoles for Optical and Electrical applications.', 'VTU December 2017', 'Comprehensive viva completed'],
                    ['2', 'Dr. Roopashree B\n(Co-Guide)', 'Bharath M J', 'Fabrication & characterization of low cost Dye Sensitized solar cells employing natural dyes.', 'VTU December 2017', 'Completed Course work'],
                    ['3', 'Dr. Chamaraja N A', 'Mr. Praveen Kumar C', 'Development of new analytical methods for the assay of some biologically important enzymes.', 'VTU September 2017', 'Comprehensive viva completed'],
                    ['3', 'Dr. Chamaraja N A', 'Mr. Shivakumara Aradhya*', 'Development of new chromogenic reagents for the trace determination of some metals and non metals of environmental interest.', 'VTU September 2017', 'Course work Completed'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ext[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('*External Research scholar Pursuing Ph.D under VTU Research Centre of other institution under the Guidance of Dr. Chamaraja N A.', style: TextStyle(fontSize: 10.5, fontStyle: FontStyle.italic, color: JSSColors.textMuted)),
          const SizedBox(height: 16),
          const Text('Industry Institute Interaction:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            '1. The department has signed MoU with JSS College of Pharmacy, Mysuru on 07.09.2020.\n\n'
            '2. The department has signed MoU with JSS Medical College, Mysuru on 19.2.2021.',
          ),
          const SizedBox(height: 16),
          const Text('Funded Research:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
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
                  4: FixedColumnWidth(120),
                  5: FixedColumnWidth(90),
                  6: FixedColumnWidth(85),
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
                    ],
                  ),
                  for (var fund in [
                    ['1', 'Development of laboratory testing facility for bio-diesel production centre at JSSATE.', 'Dr. Rathna A', '2 Years', 'DST, New Delhi', '1920000/-', 'Completed'],
                    ['2', 'Establishment of R & D lab facilities for “synthesis, characterization and study on applications of protein based polymers”.', 'Dr. B Mahesh', '3 Equal Instalments', 'VGST, Dept of IT, S&T and BT, Govt of Karnataka', '3000000/-', 'Completed'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(fund[6], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green), textAlign: TextAlign.center)),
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

  // 8. EVENTS AND SEMINARS / WORKSHOPS
  Widget _buildEventsSection() {
    return _buildSectionCard(
      title: 'EVENTS AND SEMINARS / WORKSHOPS',
      icon: Icons.calendar_today_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Regular technical seminars, expert lectures, and workshops organized for students and faculty.'),
          const SizedBox(height: 12),
          _buildPdfCard('Events & Seminars / Workshops', 'https://jssateb.ac.in/assets/CHE_Events_Seminars_Technical_Talks_organised%20(1).pdf'),
        ],
      ),
    );
  }

  Widget _buildFdpItem({required String title, required String date, required String organizer, required String details}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: JSSColors.primaryMaroon,
              fontWeight: FontWeight.w900,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded, size: 12, color: JSSColors.primaryMaroon),
              const SizedBox(width: 4),
              Text(date, style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.apartment_rounded, size: 12, color: JSSColors.textMuted),
              const SizedBox(width: 4),
              Expanded(
                child: Text(organizer, style: const TextStyle(color: JSSColors.textMuted, fontSize: 11, fontWeight: FontWeight.w600, height: 1.3)),
              ),
            ],
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              details,
              style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.35),
            ),
          ],
        ],
      ),
    );
  }

  // 9. FDPS/CONFERENCES/WORKSHOPS ORGANIZED
  Widget _buildFdpSection() {
    return _buildSectionCard(
      title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
      icon: Icons.event_note_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFdpItem(
            title: 'National Conference on Advanced Materials for Energy, Environment and Biomedical',
            date: '22nd & 23rd May 2026',
            organizer: 'Department & Electrochemical Society of India (ECSI), IISc campus, Bengaluru',
            details: 'Organized by the Department in association with ECSI.',
          ),
          _buildFdpItem(
            title: 'International Conference on Polymers for Sustainable Development',
            date: '07.02.2025 (Online)',
            organizer: 'Department & Nicolaus Copernicus University, In Torun, Poland',
            details: 'International collaborative online conference on sustainable polymers.',
          ),
          _buildFdpItem(
            title: 'National Science Fair-24',
            date: '25th - 27th August 2024',
            organizer: 'Inaugurated by Sri A. S. Kiran Kumar, Padma Shri awardee & former ISRO Chairman',
            details: 'Embodies Exhibition, Technical Talk, Unmasking Pseudo Miracles, hygiene and anxiety management, STEAM hands-on activities, Skywatch and HAM radio.',
          ),
          _buildFdpItem(
            title: 'National Science Fair-23',
            date: '31st August - 2nd September 2023',
            organizer: 'Inaugurated by Padmashri Dr. Ayyappan S, Chairman KSTA & Former Secretary DARE',
            details: 'Embodies Exhibition, Technical Talk, STEAM hands-on activities, Sky watch and HAM radio.',
          ),
          _buildFdpItem(
            title: 'Faculty Orientation Program on Revised Chemistry Syllabus-2022',
            date: '24.11.2022',
            organizer: 'Department in association with Visvesvaraya Technological University, Belagavi',
            details: 'One day Faculty Orientation Program for VTU affiliated college teachers.',
          ),
          _buildFdpItem(
            title: 'National Science Fair-22',
            date: '21st - 23rd July 2022',
            organizer: 'Inaugurated by Padmashree Dr. A. S. Kiran Kumar, Former Chairman, ISRO',
            details: 'Embodies Exhibition, Technical Talk, STEAM activities, Sky watch and HAM radio.',
          ),
          _buildFdpItem(
            title: 'VTU-VGST Sponsored FDP on Recent Trends in Applied Chemistry and Nanotechnology',
            date: '26th - 30th March 2012',
            organizer: 'Department of Chemistry, JSSATEB',
            details: 'Faculty development programme for faculties of VTU affiliated Engineering colleges.',
          ),
          const SizedBox(height: 8),
          _buildPdfCard('FDPS / Conferences / Workshops Organized', 'https://jssateb.ac.in/assets/CHE_FDPS_Conferences_Workshops%20organized%20(1).pdf'),
        ],
      ),
    );
  }

  // 10. EXTRA-CURRICULAR ACTIVITIES
  Widget _buildExtraCurricularSection() {
    return _buildSectionCard(
      title: 'EXTRA-CURRICULAR ACTIVITIES',
      icon: Icons.sports_esports_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/CHEM_ExtraCurricular_Activities%20(1).pdf'),
        ],
      ),
    );
  }

  // 11. CONTENT BEYOND SYLLABUS & GAP COVERED
  Widget _buildCbsSection() {
    return _buildSectionCard(
      title: 'CONTENT BEYOND SYLLABUS & GAP COVERED',
      icon: Icons.extension_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Content Beyond Syllabus & Gap Covered', 'https://jssateb.ac.in/assets/CBS_21-22,%2022-23,23-24%20%20%20%202024.pdf'),
        ],
      ),
    );
  }

  // 12. INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING
  Widget _buildInnovationsSection() {
    return _buildSectionCard(
      title: 'INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('In addition to the chalk and board method of teaching the faculty adopt various methods of teaching such as flipped classroom (Circulate Video & Audio material in advance & discuss the related topics in the class), google classroom where students can access study materials, Assignments, Quiz questions. The Department has initiated Research-based Pedagogical Tools (RBPT). This is a student centric learning activity that inculcates critical thinking, problem-solving abilities, and team work.'),
          const SizedBox(height: 12),
          _buildPdfCard('Invited Talk Delivered by Faculty Members', 'https://jssateb.ac.in/assets/CHEM_Invited%20talk.pdf'),
        ],
      ),
    );
  }

  // 13. PUBLICATIONS
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.menu_book_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 93 Articles in Journals / Conferences. Some of the quality publications are listed here..'),
          const SizedBox(height: 12),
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
                  const Padding(padding: EdgeInsets.all(12), child: Text('93', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('-', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('-', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/CHEM_Publications-2026%20(1).pdf'),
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
          'Chemistry Department',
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
                        child: const Icon(Icons.science_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Department of Chemistry',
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
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg', 'Chemistry Department - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildRobustImage('assets/images/physicsimg'),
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
                            'Block A • Chemistry Dept',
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
                          'assets/images/hod_chemistry.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_physics.jpg',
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
                              'Dr. Roopashree B',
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
                            Text('hodchemistry@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9449030329', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department offers core courses in chemistry for undergraduate B.E. and BSc., (Hons) students. The department has been recognized as a research center by VTU in the year 2016 and there are 5 approved guides as resource persons. Currently, 09 research scholars are working for their Ph.D. The faculty members of the department are extremely well qualified and motivated with a strong commitment in line with the Vision of JSS Mahavidyapeetha “Education for All”. The department has 2 independent fully equipped laboratories for successful teaching and research activities. The Department of chemistry emphasises on holistic teaching in an integrated manner. The Department is focused on both teaching and advanced research in the frontier areas of chemistry and its interface with allied disciplines.”',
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
                    '• Established in 1997 with dedicated faculty members, modern laboratories, and a vibrant research atmosphere providing hands-on research experience.\n\n'
                    '• Focuses on advanced areas such as advanced materials for engineering applications, bio-inorganic chemistry, bio-organic chemistry, tissue engineering, nanomaterials, biocatalysis, coordination chemistry, water treatment and smart materials for food preservation.\n\n'
                    '• Recognized by funding agencies like DST and VGST with research projects, housing equipment such as Gas Chromatograph, Karl Fisher Analyser, Rota-evaporator, UV-Visible spectrophotometer, FT-IR spectrophotometer, and corrosion testing tools.\n\n'
                    '• Faculty members have participated in rewarding collaborations with leading multinational specialists and disseminated over 90 research articles and textbooks.',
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
                    'To empower the students with the fundamentals of chemistry for an active career in technical education and research.',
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
                    '1. To contribute quality education in applied chemistry.\n\n'
                    '2. To inculcate the significance of chemistry for research and innovation.',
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

            // Sub-Sections
            _buildProgramOutcomesSection(),
            _buildDabSection(),
            _buildInfrastructureSection(),
            _buildFacultySection(),
            _buildTechnicalStaffSection(),
            _buildSupportingStaffSection(),
            _buildResearchSection(),
            _buildEventsSection(),
            _buildFdpSection(),
            _buildExtraCurricularSection(),
            _buildCbsSection(),
            _buildInnovationsSection(),
            _buildPublicationsSection(),
            _buildSectionCard(
              title: 'ADDITIONAL DETAILS',
              icon: Icons.verified_user_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Department News Letter 2026', 'https://jssateb.ac.in/assets/CATALYST%20(1).pdf'),
                  _buildPdfCard('Department News Letter 2025', 'https://jssateb.ac.in/assets/Catalyst_Vol_II%20.pdf'),
                  _buildPdfCard('Achievements of Staff Details', 'https://jssateb.ac.in/assets/Achievements%20of%20Staff%20Details.pdf'),
                  _buildPdfCard('Societal Membership', 'https://jssateb.ac.in/assets/Certificat%20Membership%202024.pdf'),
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
