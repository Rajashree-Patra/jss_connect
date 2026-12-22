import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ElectronicsInstrumentationDepartmentScreen extends StatefulWidget {
  const ElectronicsInstrumentationDepartmentScreen({super.key});

  @override
  State<ElectronicsInstrumentationDepartmentScreen> createState() => _ElectronicsInstrumentationDepartmentScreenState();
}

class _ElectronicsInstrumentationDepartmentScreenState extends State<ElectronicsInstrumentationDepartmentScreen> {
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

  // Subsection 1: PEO
  Widget _buildPeoSection() {
    return _buildSectionCard(
      title: 'PROGRAM EDUCATIONAL OBJECTIVES',
      icon: Icons.track_changes_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(105), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('PEO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Objectives :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PEO - 1', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('To strengthen the concepts and fundamentals of Instrumentation Engineering.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PEO - 2', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('To prepare graduates for the design and development of innovative instrumentation systems through value added courses and workshops.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PEO - 3', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('To prepare graduates for successful career in Instrumentation industries and R&D organization to solve engineering problems.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PEO - 4', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('To prepare graduates who will exhibit teamwork & leadership with effective communication skills in inter-disciplinary projects.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
        ],
      ),
    );
  }

  // Subsection 2: PSO
  Widget _buildPsoSection() {
    return _buildSectionCard(
      title: 'PROGRAM SPECIFIC OUTCOMES',
      icon: Icons.domain_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(105), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Specific Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PSO-1', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('Able to analyze and interpret experiments to apply creativity in the design and implementation of instrumentation and automation systems.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
          TableRow(
            decoration: const BoxDecoration(color: Colors.white),
            children: [
              const Padding(padding: EdgeInsets.all(8), child: Text('PSO-2', style: TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
              const Padding(padding: EdgeInsets.all(8), child: Text('Able to utilize appropriate knowledge, skills and modern tools for designing advanced instruments in multidisciplinary environment to cater to industrial and societal needs.', style: TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
            ],
          ),
        ],
      ),
    );
  }

  // Subsection 3: DAB & PAC
  Widget _buildDabSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
      icon: Icons.group_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The department Academic advisory committee comprises HOD, senior faculty, one external academician, one member from industry and one internal academician. The committee will review the academic quality and suggest improvements in the related areas.'),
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
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. P Mallu\nPrincipal, JSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in, Ph No: 9480057349', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Internal Academician Chairman', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('2', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. K S Bhanumathi\nAssociate Professor & Head, Dept. of E&IE JSSATE, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Internal Academician Convener', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('3', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Mr. Prashanth D Mahajan\nBGK Medical Technologies & Solutions, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Parent-Member', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('4', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Mr. Ravi Bhat\nImpact Engineering Solutions Private Limited, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Industry Representative - Member', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('5', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. S C Prasanna kumar\nProfessor, Dept. of E&IE, RV College of Engineering, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('External Academician', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('6', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Ms. Apoorva Hegde\nBlu Tech Talent Plus LLP., Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Alumnus Member', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('7', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Ms. Samruddhi R\n7th Sem Student, Dept. of E&IE, JSSATE, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Student', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('8', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Mr. Nischith Gowda\n7th Sem Student, Dept. of E&IE, JSSATE, Bengaluru', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Student', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('9', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. Nagesha\nAssociate Professor, Dept. of Electronics & Instrumentation Engg, JSSATE', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Internal Academician', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('10', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Mrs. Shilpa H R\nAsst. Professor, Dept. of Electronics & Instrumentation Engg, JSSATE', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Member & Co-Ordinator', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Program Assessment Committee:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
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
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. K S Bhanumathi (HOD)', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Chairman', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('2', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dr. Sharada S Dambal (Assistant Professor)', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Member', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('3', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Mrs. Shilpa H R (Assistant Professor)', style: TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Convener', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Subsection 4: Infrastructure & Facilities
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
                  const Padding(padding: EdgeInsets.all(8), child: Text('Analog Electronics Laboratory', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Dual trace oscilloscope, Regulated power supply, Analog IC trainer kits, Analog IC tester, Function generators.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('Digital Electronics Laboratory', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Digital storage oscilloscope, Dual trace oscilloscope, Regulated power supply, Digital IC trainer kits, Digital IC tester, Function generators.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('Computer Laboratory', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Logic Analyzer, DSP kits, FPGA kits, Interfacing modules, ARM CORTX kits.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('Instrumentation & Process Control Laboratory', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('Programmable Logic Controller, Temperature analyzer, Flow analyzer, Level analyzer, Bottle filling system, AC & DC bridges, LCR-Q meter, Dual Trace Oscilloscope, Function Generator, Regulated power supply.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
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
                  const Padding(padding: EdgeInsets.all(8), child: Text('AIoT Skill Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('STM32 ARM Cortex M4 Microcontroller Unit with IoT Connectivity, STMicroelectronics Edge AI Developer Kit & NanoEdge AI Edu Pack, Sensors Bundle: Air Quality, Soil Moisture, Motion & Vibration, Light, Temperature & Humidity, PIR, Ultrasonic, Pressure, Proximity, Pulse Oximeter, ECG Sensor Module, Gas Sensor, Interfaces-Motors, OLED display, MicroSD Card Data logger, HP Pro tower 280 G9 PCI Desktop Computers.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Class Rooms:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          _buildTextContent('Department has four spacious class rooms with adequate seating capacity. Each class room is provided with Computer system, LCD Projector with screen facility for Audio/ Visual purpose. In addition Green glass board and Podium are provided in each class rooms.'),
          const SizedBox(height: 14),
          const Text('Department Library:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          _buildTextContent('The EIE Dept. Library has good collection of books related curriculum, competitive exams and general. They are available exclusively to students, faculty and researchers of the department. It has more than 1500 text books and reference books, project reports, seminar reports, CDs, and previous years’ VTU question papers.'),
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
              _buildGalleryItem(context, 'assets/images/eie_analog_electronics_lab', 'Analog Electronics Lab'),
              _buildGalleryItem(context, 'assets/images/eie_digital_electronics_lab', 'Digital Electronics Lab'),
              _buildGalleryItem(context, 'assets/images/eie_computer_lab', 'Computer Lab'),
              _buildGalleryItem(context, 'assets/images/eie_process_control_lab', 'Process Control Lab'),
              _buildGalleryItem(context, 'assets/images/eie_instrumentation_lab', 'Instrumentation Lab'),
              _buildGalleryItem(context, 'assets/images/eie_library_1', 'Library (1)'),
              _buildGalleryItem(context, 'assets/images/eie_library_2', 'Library (2)'),
              _buildGalleryItem(context, 'assets/images/eie_library_3', 'Library (3)'),
              _buildGalleryItem(context, 'assets/images/eie_classroom', 'Classroom'),
            ],
          ),
        ],
      ),
    );
  }

  // Subsection 5: Teaching Faculty
  Widget _buildFacultySection() {
    return _buildSectionCard(
      title: 'TECAHING FACULTY',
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
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Dr. Thejaswini P', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech., Ph.D.\n(VLSI Design)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('18.6', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('31-08-2007', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Dr. Thejaswini P Profile', 'https://jssateb.ac.in/assets/images/ei/profile/JSSATEB-E&IE-Profile-Dr.Thejaswini%20P.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('thejaswinip@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('2', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Dr. Nagesha', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech., Ph.D.\n(WSN)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Associate Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('26', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('12-07-2001', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Dr. Nagesha Profile', 'https://jssateb.ac.in/assets/images/ei/profile/JSSATEB-EIE-Profile-Dr.Nagesha2026.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('nagesha@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('3', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Dr. K S Bhanumathi', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech., Ph.D.\n(Signal Processing)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Associate Professor & Head', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('19', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('10-07-2005', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Dr. K S Bhanumathi Profile', 'https://jssateb.ac.in/assets/KSB%20profile%20as%20on%2021.08.2024%20for%20college%20website.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('bhanumathiks@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('4', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Mr. B R Renukumar', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech.\n(Biomedical)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('30', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('09-11-2002', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Mr. B R Renukumar Profile', 'https://jssateb.ac.in/assets/JSSATEB-EIE-Profile-Mr.B.R.Renukumar.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('brrenukumar@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('5', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Mrs. Harshitha S', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech.\n(Signal Processing)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('10', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('29-07-2015', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Mrs. Harshitha S Profile', 'https://jssateb.ac.in/assets/images/ei/profile/JSSATEB-EIE-Profile-Mrs.Harshitha.S.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('harshithas@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('6', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Mrs. Sowmya M S', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech.\n(Image Processing)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('10', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('01-10-2016', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Mrs. Sowmya M S Profile', 'https://jssateb.ac.in/assets/JSSATEB-Profile_MSS_18.09.2024.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('sowmya_ms@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('7', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Mrs. Nagarathna N', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech.\n(Digital Electronics)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('8', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('05-10-2016', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Mrs. Nagarathna N Profile', 'https://jssateb.ac.in/assets/images/ei/profile/JSSATEB-EIE-Profile-Mrs.N.Nagarathna%2027-11-2026.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('nagarathna@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('8', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Dr. Sharada Suresh Dambal', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech., Ph.D.\n(Electronics & Inst.)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('3', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('07-05-2024', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Dr. Sharada Suresh Dambal Profile', 'https://jssateb.ac.in/assets/JSSATEB-Profile%20-sharada%20(1).pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('sharadadambal@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('9', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Mrs. Shilpa H R', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('B.E., M.Tech.\n(ECE)', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Assistant Professor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('3.8', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('24-05-2024', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Regular', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    child: InkWell(
                      onTap: () => _openPdf(context, 'Mrs. Shilpa H R Profile', 'https://jssateb.ac.in/assets/SHILPA_faculty_profile1.pdf'),
                      child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                    ),
                  ),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('shilpahr@jssateb.ac.in', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Subsection 6: Technical Staff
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
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('1', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Srikantaswamy S C', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('B.E', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Foreman', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('23.9', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('srikantaswamysc@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('2', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Shivaprakash B', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip EEE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Instructor', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('19.5', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('shivaprakashb@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('3', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mrs. Deepa Biradar', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip E&C', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Instructor', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('17', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('deepabiradar@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('4', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Chandan. N', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip E&C', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Instructor', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('12', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('chandan@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('5', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Lingaraju. M.N', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip ME', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Instructor', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('9', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('lingarajumn@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Subsection 7: Supporting Staff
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
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('1', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Mohan H P', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip ME', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Lab Helper', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('15', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('mohanhpjssate@gmail.com', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('2', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Lokesh.B', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Dip EEE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Lab Helper', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('15.5', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('lokeshb@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('3', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Mr. Chandra Mouli. H.R', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('B.A', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Attender', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('15', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('chandramoulihr@jssateb.ac.in', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Subsection 8: FDPs / Conferences / Workshops Organized
  Widget _buildFdpSection() {
    return _buildSectionCard(
      title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
      icon: Icons.event_note_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('FDPs/Conferences/Workshops organized', 'https://jssateb.ac.in/assets/EVENTS%20ORGANISED%20IN%20THE%20DEPARTMENT_Updated%202025-26%20(1).pdf'),
        ],
      ),
    );
  }

  Widget _buildSocietyCard({
    required String acronym,
    required String fullName,
    required String description,
    List<String>? objectives,
    List<String>? benefits,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  acronym,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  fullName,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: JSSColors.textDark,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (objectives != null && objectives.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'Objectives:',
              style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 11.5),
            ),
            const SizedBox(height: 4),
            ...objectives.map((obj) => Padding(
                  padding: const EdgeInsets.only(bottom: 3, left: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Text(
                          obj,
                          style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
          if (benefits != null && benefits.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'Benefits:',
              style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 11.5),
            ),
            const SizedBox(height: 4),
            ...benefits.map((ben) => Padding(
                  padding: const EdgeInsets.only(bottom: 3, left: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('✓ ', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Text(
                          ben,
                          style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }

  // Subsection 9: Department Forum
  Widget _buildForumSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT FORUM',
      icon: Icons.forum_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'The department fosters technical excellence, leadership, and professional networking through active student chapters and professional bodies.',
          ),
          const SizedBox(height: 12),
          _buildSocietyCard(
            acronym: 'ISOI',
            fullName: 'Instrument Society of India',
            description: 'Established in 1970 with headquarters at Indian Institute of Science (IISc), Bangalore. It has 6 chapters (Delhi, Chennai, Hyderabad, Dehradun, Pune, and Cochin) acting as a vital link between academic institutions and the instrumentation industry.',
            objectives: [
              'To provide a forum for pooling knowledge and experience of individuals, scientific institutions, and industrial organizations interested in developing instruments and instrumentation systems.',
              'To act as an exchange bureau for dissemination of technical information through periodic and special publications.',
            ],
            benefits: [
              'Students receive free journal copies throughout their membership duration.',
              'Concessions in registration fees for Conferences, Symposia, and Workshops organized by ISOI.',
            ],
          ),
          _buildSocietyCard(
            acronym: 'ISTE',
            fullName: 'Indian Society for Technical Education',
            description: 'The Indian Society for Technical Education (ISTE) is the leading National Professional non-profit making Society for the Technical Education System in our country with the motto of Career Development of Teachers and Personality Development of Students and overall development of our Technical Education System.',
            objectives: [
              'This Forum provides guidance and training to students to develop better learning skills and personality to exhibit technical skill, presentation skill, communication skill in organising various events for students in the technical field.',
              'Providing quality training programmes to teachers and administrators of technical institutions to update their knowledge and skills in their fields of activity.',
              'To assist and contribute in the production and development of top quality professional engineers and technicians needed by the industry and other organisations.',
              'Providing guidance and training to students to develop better learning skills and personality.',
            ],
            benefits: [
              'A Member of a National Professional Organisation.',
              'Preference to attend short-term training programme for the academic excellence and to become eligible for career advancement opportunities.',
              'Getting monthly e-copy of ISTE Newsletter by email.',
              'Quarterly Indian journal of Technical Education (at concessional rates).',
              'Many more publications for Self Development, Institution Development, etc. (at concessional rates).',
              'Eligible to participate in Chapter level, Section level and National Level Conferences, Workshops and other activities of your academic interest etc.',
            ],
          ),
          _buildSocietyCard(
            acronym: 'IETE',
            fullName: 'Institution of Electronics and Telecommunication Engineers',
            description: 'The Institution of Electronics and Telecommunication Engineers (IETE) is India\'s leading recognised professional society devoted to the advancement of Science and Technology of Electronics, Telecommunication & IT. Founded in 1953. The IETE is the National Apex Professional body of Electronics and Telecommunication, Computer Science and IT Professionals. The IETE conducts and sponsors technical meetings, conferences, symposia, and exhibitions all over India, publishes technical journals and provides continuing education as well as career advancement opportunities to its members.',
            objectives: [
              'To plan and organize technical programmes and activities, such as, special lectures, workshops, seminars, symposia, exhibitions etc for the benefit of student members on a regular basis.',
              'To provide a common platform for the student members to exchange ideas and information on the topics of their interest e.g. curriculum, employment / higher educational opportunities, emerging trends, new development etc.',
              'To facilitate technical visits / practical training / project work / employment, of the student members in R&D laboratories, industries, academic institutions etc.',
              'To encourage team work and the spirit of self-reliance among the student members.',
              'To serve as a focal point at the institution on all aspects of professional development of the student members.',
            ],
            benefits: [
              'All the members of IETE Students Forum have priority for publishing their papers in Journal of Education. They can also subscribe for other publication of the IETE, viz. IETE Journal of Research and IETE Technical Review.',
            ],
          ),
          const SizedBox(height: 8),
          _buildPdfCard('Department Forum Activities', 'https://jssateb.ac.in/assets/images/ei/JSSATE-EIE-Department%20Forum_%20activities.pdf'),
        ],
      ),
    );
  }

  // Subsection 10: Research Initiatives
  Widget _buildResearchSection() {
    return _buildSectionCard(
      title: 'RESEARCH INITIATIVES',
      icon: Icons.biotech_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'VTU Research Centre in the Department of Electronics & Instrumentation Engineering was started in the year 2012, with provision for Ph.D. (Full Time / Part Time), Integrated Ph.D. and M.Sc. (Engg.). Since then the research facility is available for research scholars to carry out research in their specific area.\n\n'
            'Students and research scholars are encouraged to take up interdisciplinary research in various domains like cryptography, Signal & Image Processing, Wireless Sensors Network, Deep Learning. Two faculty members are guiding Ph.D. students in various fields. Open Seminars for Research Scholars will be conducted at regular intervals to assess their research progress.',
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
                  1: FixedColumnWidth(130),
                  2: FixedColumnWidth(150),
                  3: FixedColumnWidth(140),
                  4: FixedColumnWidth(110),
                  5: FixedColumnWidth(80),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Research Scholar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Area', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('University', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Year', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  for (var row in [
                    ['1', 'Dr. D Jayadevappa', 'Sharan Kumar', 'Image Processing', 'VTU, Belagavi', '2018'],
                    ['2', 'Dr. D Jayadevappa', 'Subhodh S. Ingaleshwar', 'Image Processing', 'VTU, Belagavi', '2020'],
                    ['3', 'Dr. D Jayadevappa', 'Manjula C', 'Digital Automation', 'VTU, Belagavi', '2021'],
                    ['4', 'Dr. D Jayadevappa', 'Bhanumathi K.S', 'Signal Processing', 'VTU, Belagavi', '2023'],
                    ['5', 'Dr. D Jayadevappa', 'Mamatha B Shetty', 'Image Processing', 'VTU, Belagavi', '2024'],
                    ['6', 'Dr. D Jayadevappa', 'Komala K', 'Signal Processing', 'VTU, Belagavi', '2024'],
                    ['7', 'Dr. D Jayadevappa', 'Sumana Achar', 'Wireless Sensor Networks', 'VTU, Belagavi', '2024'],
                    ['8', 'Dr. D Jayadevappa', 'Duney D. Sham', 'Energy Management Systems', 'VTU, Belagavi', '2025'],
                    ['9', 'Dr. D Jayadevappa', 'Sachin A. Urabinahatti', 'Image Processing', 'VTU, Belagavi', '2025'],
                    ['10', 'D. Maheshkumar', 'Chethanraj Dongarsane', 'Wireless Sensor Networks', 'VTU, Belagavi', '2023'],
                    ['11', 'D. Maheshkumar', 'Vijayalakshmi V', 'Remote Sensing', 'VTU, Belagavi', '2024'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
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
                ['1', 'Dr. D Jayadevappa', 'Medical Image Processing, Instrumentation & Measurements.'],
                ['2', 'Dr. D Mahesh Kumar', 'Biomedical Signal Processing'],
                ['3', 'Dr. Sharada Suresh Dambal', 'Biomedical Signal Processing, VLSI Design'],
                ['4', 'Dr. Thejaswini P', 'VLSI & Embedded Systems, Image Processing, H/W security'],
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
          const Text('Industry Institute Interaction:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent('The department has signed MoU with GTTC on 21.11.2025 to provide students and faculty internships, projects, industrial visits, etc.'),
        ],
      ),
    );
  }

  // Subsection 11: Placements
  Widget _buildPlacementsSection() {
    return _buildSectionCard(
      title: 'PLACEMENTS',
      icon: Icons.trending_up_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'Department has a good placement record with an average placement percentage of more than 70%. The students of the department are provided placement training programs in both soft skills and domain specific skills.\n\n'
            'Students are placed in companies like Yokogawa, Siemens, Toyota, Bosch, Accenture, TCS, Infosys, Wipro etc.',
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
                      for (var val in ['63', '46', '29', '32', '43', '29', '39', '41', '42', '53'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students placed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['22', '20', '13', '24', '34', '23', '22', '31', '27', '26'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('Higher studies', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['-', '4', '7', '1', '-', '2', '1', '3', '4', '2'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Placement Details (Year Wise)', 'https://jssateb.ac.in/assets/EIE_Placement%20List_to%20website%2001-12-2026.pdf'),
        ],
      ),
    );
  }

  // Subsection 12: Extra-Curricular Activities
  Widget _buildExtraCurricularSection() {
    return _buildSectionCard(
      title: 'EXTRA-CURRICULAR ACTIVITIES',
      icon: Icons.sports_esports_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Students of the department are encouraged to participate in various co-curricular and extra-curricular activities. They are also encouraged to participate in intercollegiate fests and competitions.'),
          const SizedBox(height: 12),
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/EIE%20Details%20of%20Program%20level%20Extra%20&%20Co-curricular%20activities_30-11-2026.pdf'),
        ],
      ),
    );
  }

  // Subsection 13: Events and Seminars / Workshops
  Widget _buildEventsSection() {
    return _buildSectionCard(
      title: 'EVENTS AND SEMINARS / WORKSHOPS',
      icon: Icons.calendar_today_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The department organizes regular events like industrial visits, workshops and seminars for the students to cater the practical knowledge.'),
          const SizedBox(height: 12),
          _buildPdfCard('Events-Seminars-Workshops Details (Year Wise)', 'https://jssateb.ac.in/assets/images/ei/EVENTS%20ORGANISED%20IN%20THE%20DEPARTMENT_Updated.pdf'),
        ],
      ),
    );
  }

  // Subsection 14: Innovations by the Faculty in Teaching and Learning
  Widget _buildInnovationsSection() {
    return _buildSectionCard(
      title: 'INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The Department faculty make use of various innovative pedagogical methods like E-Learning, Problem solving, Collaborative Learning, Case study & presentations, activity-based learning, simulations etc., in teaching & learning process in addition to traditional classroom teaching.'),
          const SizedBox(height: 12),
          _buildPdfCard('Innovations Details', 'https://jssateb.ac.in/assets/images/ei/EI_Innovations.pdf'),
        ],
      ),
    );
  }

  // Subsection 15: Distinguished Alumni
  Widget _buildAlumniSection() {
    return _buildSectionCard(
      title: 'DISTINGUISHED ALUMNI',
      icon: Icons.school_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The Department of Electronics & Instrumentation Engineering has over 1000 Alumni who are working in esteemed organizations and have got established in their career.'),
          const SizedBox(height: 12),
          _buildPdfCard('Distinguished Alumni', 'https://jssateb.ac.in/assets/images/ei/EI-Distinguished-Alumni.pdf'),
        ],
      ),
    );
  }

  // Subsection 16: Publications
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.menu_book_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Faculty members and research scholars publish quality research papers in international journals and conferences, supported by special institutional funds.\n\nPapers published in last Five years:'),
          const SizedBox(height: 12),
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
                  const Padding(padding: EdgeInsets.all(12), child: Text('110', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('32', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/EIE_Research_Publications_2023-2026.pdf'),
        ],
      ),
    );
  }

  // Subsection 17: Department Newsletters
  Widget _buildNewslettersSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT NEWSLETTERS',
      icon: Icons.newspaper_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Periodic publication of departmental newsletters showcasing student achievements, research activities, and technical articles.'),
          const SizedBox(height: 12),
          _buildPdfCard('NEWS LETTER 2025 ISSUE (Volume 10 / Issue 1 / 2025)', 'https://jssateb.ac.in/assets/EIE%20Newsletter%20Volume%2010%20issue%201.pdf'),
          _buildPdfCard('NEWS LETTER 2026 ISSUE (Volume 10 / Issue 2 / 2026)', 'https://jssateb.ac.in/assets/department%20newsletter-2.pdf'),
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
          'Electronics and Instrumentation Engg.',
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
                        child: const Icon(Icons.memory_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Electronics & Instrumentation',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block B • UG & Research Centre',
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
                            'UG Program – NBA Accredited up to 30.06.2025',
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
                  onTap: () => _openImageViewer(context, 'assets/images/eie_img.jpg', 'EIE Department - Block B'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/eie_img.jpg',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/eie_img.jpeg',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (context, err1, st1) => Image.asset(
                            'assets/images/ece_img.jpeg',
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                            errorBuilder: (context, err, st) => Container(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.memory_rounded, size: 42, color: JSSColors.primaryMaroon),
                                    SizedBox(height: 6),
                                    Text('Save image as: eie_img.jpg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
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
                            'Block B • EIE Dept',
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
                          'assets/images/hod_eie.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_ece.jpg',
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
                              'Dr. K S Bhanumathi',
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
                            Text('hodeie@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9844892926', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“Over more than two decades, the Department of Electronics & Instrumentation Engineering is providing an enviable opportunity to engineering aspirants for pursuing career in multidisciplinary fields. The Department focuses on policy of imparting quality education with an ultimate goal of student satisfaction through involvement of dedicated and empowered faculty. At the same time, emphasis is also given to research and knowledge creation. The Department is excelling with regular University ranks, good placement of students in reputed industries and strong alumni base. With this foreword, on behalf of the Dept. of E & IE, I welcome the students to the Department and assure them of cooperation throughout their career building.”',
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
                    '• Established in 1997, affiliated to VTU Belagavi, with an intake of 60 students and recognized as a research centre to offer Ph.D. programmes to cater industry & societal needs.\n\n'
                    '• Curricular Aspects: Continuous interaction through Department Advisory Board (DAB), student internships, and industry collaborative projects.\n\n'
                    '• Teaching-Learning & Evaluation: Outcome-Based teaching pedagogy since 2007 (COs, POs, ABL, PBL, CBS by industry experts, and VAP).\n\n'
                    '• Research, Innovations & Collaboration: Research centre since 2012 for Ph.D. admissions in Signal & Image Processing, WSN, AI, and ML. Associated with professional bodies like ISoI, ISTE, and IETE.\n\n'
                    '• Student Support & Progression: Pre-placement training, GATE/GRE awareness, professional students association “INSTRA” (organizing techno-cultural fest “Anantham” and project exhibition “Sanrachana”), and socio-welfare unit “ABHYUDAYA”.\n\n'
                    '• Faculty: Well qualified and highly experienced faculty members supported by special funding for publications and FDPs.',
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
                    'To become globally competent in the field of Electronics and Instrumentation Engineering through education, research & personality development.',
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
                    '1. Provide quality education by enriching students with technical knowledge and skills through holistic learning environment and state-of-the-art facility.\n\n'
                    '2. Encourage students to pursue higher education and engage themselves in research and development.\n\n'
                    '3. Instill students with professionalism and ethics who can work to fulfill the needs of industry & society.',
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

            // All 17 Sub-sections in exact order requested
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
            _buildInnovationsSection(),
            _buildAlumniSection(),
            _buildPublicationsSection(),
            _buildNewslettersSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
