import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class McaDepartmentScreen extends StatefulWidget {
  const McaDepartmentScreen({super.key});

  @override
  State<McaDepartmentScreen> createState() => _McaDepartmentScreenState();
}

class _McaDepartmentScreenState extends State<McaDepartmentScreen> {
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

  Widget _buildCompanyGrid(List<String> items) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.business_rounded, size: 14, color: JSSColors.primaryMaroon),
            const SizedBox(width: 6),
            Text(
              item,
              style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      )).toList(),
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

  // 1. PROGRAM EDUCATIONAL OUTCOMES
  Widget _buildPeoSection() {
    return _buildSectionCard(
      title: 'PROGRAM EDUCATIONAL OUTCOMES',
      icon: Icons.track_changes_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(85), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          for (var peo in [
            ['PEO-1', 'Graduates shall possess professional skills to build sustainable and inclusive applications for changing IT Technologies.'],
            ['PEO-2', 'Graduates shall possess technical excellence in their workspace and professional growth.'],
            ['PEO-3', 'Graduates shall possess entrepreneurial qualities through interpersonal skills and teamwork.'],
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
      content: Table(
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
            ['PSO-1', 'Design and develop sustainable applications using principles of mathematics, computing and business foundations.'],
            ['PSO-2', 'Inculcate technical skills to develop innovative products to solve real-time societal problems in an ethical way.'],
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

  // 3. PROGRAM OUTCOMES
  Widget _buildPoSection() {
    return _buildSectionCard(
      title: 'PROGRAM OUTCOMES',
      icon: Icons.fact_check_rounded,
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
            ['PO-1', 'Foundation Knowledge: Apply knowledge of mathematics, programming logic and coding fundamentals for solution architecture and problem solving'],
            ['PO-2', 'Problem analysis: Identify, review, formulate and analyse problems for primarily focusing on customer requirements using critical thinking frameworks.'],
            ['PO-3', 'Development of Solutions: Design, develop and investigate problems with as an innovative approach for solutions incorporating ESG/SDG goals. life cost, net zero carbon, culture, society and environment as required.(WK5)'],
            ['PO-4', 'Modern Tool Usage: Select, adapt and apply modern computational tools such as development of algorithms with an understanding of the limitations including human biases.'],
            ['PO-5', 'Engineering Tool Usage: Individual and Teamwork: Function and communicate effectively as an individual or a team leader in diverse and multidisciplinary groups. Use methodologies such as agile.'],
            ['PO-6', 'Project Management and Finance: Use the principles of project management such as scheduling, work breakdown structure and be conversant with the principles of Finance for profitable project management. culture and environment. (WK1, WK5, and WK7).'],
            ['PO-7', 'Ethics: Commit to professional ethics in managing software projects with financial aspects. Learn to use new technologies for cyber security and insulate customers from malware'],
            ['PO-8', 'Life-long learning: Change management skills and the ability to learn, keep up with contemporary technologies and ways of working'],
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
    );
  }

  // 4. ABOUT MASTER OF COMPUTER APPLICATIONS
  Widget _buildAboutMcaSection() {
    return _buildSectionCard(
      title: 'ABOUT MASTER OF COMPUTER APPLICATIONS',
      icon: Icons.info_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.verified_rounded,
            title: 'AICTE Approved & VTU Affiliated (Since 2022-23)',
            description: 'Master of Computer Applications (MCA) is a two-year Post-Graduate Program affiliated to Visvesvaraya Technological University (VTU), Belagavi, Karnataka, India and approved by the All India Council of Technical Education (AICTE), New Delhi.',
          ),
          _buildResearchHighlight(
            icon: Icons.code_rounded,
            title: 'Theory & Practical Blend',
            description: 'The program is a unique blend of theoretical and practical knowledge that endues MCA students with an opportunity to work with different tools to develop better and faster applications.',
          ),
        ],
      ),
    );
  }

  // 5. WHY MCA PROGRAM?
  Widget _buildWhyMcaSection() {
    return _buildSectionCard(
      title: 'WHY MCA PROGRAM?',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.trending_up_rounded,
            title: 'High Demand in IT Sector',
            description: 'MCA graduates are in great demand in the Indian job sector currently. They have the great opportunity to work in both public as well as private sectors in growing IT destinations.',
          ),
          _buildResearchHighlight(
            icon: Icons.workspace_premium_rounded,
            title: 'Technical & Professional Degree',
            description: 'MCA is considered to be one of the technical and professional degrees, leading to a successful and bright career in India and abroad.',
          ),
        ],
      ),
    );
  }

  // 6. TEACHING FACULTY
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
              5: FixedColumnWidth(80),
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
                  'name': 'Dr. Rohitaksha. K',
                  'qual': 'B.E, M.Tech, Ph.D.\n(Networking and Internet Engg)',
                  'desig': 'Associate Professor & Head',
                  'exp': '13.6',
                  'doj': '25-07-13',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Rohitaksha_K.pdf',
                  'email': 'rohithakshak@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Dr. Jayasimha S R',
                  'qual': 'MCA, M.Tech, PhD',
                  'desig': 'Associate Professor',
                  'exp': '13',
                  'doj': '03-08-2024',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Dr_Jayasimha_New_CV.pdf',
                  'email': 'jayasimhasr@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Ms. Komala H S',
                  'qual': 'BCA, MCA',
                  'desig': 'Assistant Professor',
                  'exp': '02',
                  'doj': '02-11-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Komala-HS.pdf',
                  'email': 'komalahs@jssateb.ac.in'
                },
                {
                  'no': '4',
                  'name': 'Mrs. Monisha B',
                  'qual': 'BCA, MCA',
                  'desig': 'Assistant Professor',
                  'exp': '12',
                  'doj': '01-12-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Monisha%20B_Faculty_profile_Website.pdf',
                  'email': 'monishas@jssateb.ac.in'
                },
                {
                  'no': '5',
                  'name': 'Mrs. Megha S A',
                  'qual': 'BCA, MCA',
                  'desig': 'Assistant Professor',
                  'exp': '02',
                  'doj': '04-12-2023',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Megha-S-A.pdf',
                  'email': 'meghasa@jssateb.ac.in'
                },
                {
                  'no': '6',
                  'name': 'Mrs. Amrutha C M',
                  'qual': 'BSc, MCA',
                  'desig': 'Assistant Professor',
                  'exp': '05',
                  'doj': '21-08-2024',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Amrutha-CM.pdf',
                  'email': 'cmamrutha@jssateb.ac.in'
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

  // 7. TECHNICAL STAFF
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
              2: FlexColumnWidth(1.3),
              3: FlexColumnWidth(1.1),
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
                {'no': '1', 'name': 'Ms. Kavya N', 'qual': 'DCS, B.Sc.(IT)', 'desig': 'Instructor', 'exp': '9', 'email': 'kavyan@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. Mahadevaprasad G S', 'qual': 'DEEE', 'desig': 'Instructor', 'exp': '8', 'email': 'mahadevaprasadgs@jssateb.ac.in'},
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

  // 8. SUPPORTING STAFF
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
                {'no': '1', 'name': 'Mr. Mahadevaswamy M', 'qual': 'DEC', 'desig': 'Lab Helper', 'exp': '13', 'email': 'mahadevswamym@jssateb.ac.in'},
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

  // 9. CAREER OPPORTUNITIES
  Widget _buildCareerSection() {
    final careers = [
      'Application Software',
      'Hardware Technology',
      'Management Information Systems',
      'Networking & Cybersecurity',
      'Research & Development (R&D)',
      'IT Consultancy & MNCs',
    ];

    return _buildSectionCard(
      title: 'CAREER OPPORTUNITIES',
      icon: Icons.work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.explore_rounded,
            title: 'Multiple Specializations & Sectors',
            description: 'MCA program offers multiple specializations like application software, hardware technology, management information systems, networking, and the Internet. A career after MCA is full of opportunities including R&D, IT consultancy, and MNCs across private and public sectors.',
          ),
          const SizedBox(height: 12),
          const Text('Key Career Domains:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: careers.map((job) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF8F3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_rounded, size: 14, color: JSSColors.primaryMaroon),
                  const SizedBox(width: 6),
                  Text(
                    job,
                    style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  // 10. MAJOR COMPANIES RECRUITING MCA GRADUATES
  Widget _buildRecruitersSection() {
    final companies = [
      'Adobe', 'Amazon', 'IBM', 'Accenture', 'Flipkart', 'Cognizant', 'Wipro', 'Mindtree', 'TCS', 'Bosch', 'Infosys', 'Unisys', 'HCL', 'Mphasis'
    ];

    return _buildSectionCard(
      title: 'MAJOR COMPANIES RECRUITING MCA GRADUATES',
      icon: Icons.business_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Top multinational corporations and industry leaders actively recruiting our postgraduate computing graduates:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(companies),
        ],
      ),
    );
  }

  // 11. COMPANIES OFFERING INTERNSHIPS WITH STIPEND
  Widget _buildInternshipsSection() {
    final interns = [
      'Samsung', 'Intel', 'Cognizant', 'Onedirect', 'AOL', 'Betsol', 'Textron', 'Credator', 'Advanced systems Pvt. Ltd', 'Headspin', 'Evertz', 'mUni Campus'
    ];

    return _buildSectionCard(
      title: 'COMPANIES OFFERING INTERNSHIPS WITH STIPEND',
      icon: Icons.monetization_on_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Prestigious companies providing hands-on internship opportunities with attractive stipends for MCA students:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(interns),
        ],
      ),
    );
  }

  // 12. PROGRAM CURRICULUM
  Widget _buildCurriculumSection() {
    return _buildSectionCard(
      title: 'PROGRAM CURRICULUM',
      icon: Icons.auto_stories_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.school_rounded,
            title: '4-Semester Postgraduate Degree',
            description: 'Master of Computer Applications is a four-semester post-graduate degree program covering Computer Science fundamentals such as Mathematics, Operating Systems, Data Structures, Computer Networks, Design & Analysis of Algorithms, and DBMS.',
          ),
          _buildResearchHighlight(
            icon: Icons.extension_rounded,
            title: 'Advanced Electives & Specializations',
            description: 'Data Mining, Operations Research, Pattern Recognition, Cloud Computing, Mobile Apps, Natural Language Processing, and many more electives available for students to pick from.',
          ),
          _buildResearchHighlight(
            icon: Icons.work_rounded,
            title: 'Projects & Internships',
            description: 'During their third and fourth semesters, students take up major industrial projects and internships.',
          ),
        ],
      ),
    );
  }

  // 13. INDUSTRY COLLABORATION FOR THE PROGRAM
  Widget _buildCollaborationSection() {
    final collabs = [
      'M/s Honeywell',
      'M/s Infosys',
      'M/s. Qualitas Technologies Pvt. Ltd.',
    ];

    return _buildSectionCard(
      title: 'INDUSTRY COLLABORATION FOR THE PROGRAM',
      icon: Icons.handshake_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Several MoUs with industries established for student training, seminars, internships, and project work:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(collabs),
        ],
      ),
    );
  }

  // 14. ADDITIONAL DETAILS
  Widget _buildAdditionalDetailsSection() {
    return _buildSectionCard(
      title: 'ADDITIONAL DETAILS',
      icon: Icons.verified_user_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Placements Statistics 2025', 'https://jssateb.ac.in/assets/MCA-Placements-2025.pdf'),
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/MCA-Extra_Curricular.pdf'),
          _buildPdfCard('Journal Publications', 'https://jssateb.ac.in/assets/MCA-Journal-Publications.pdf'),
          _buildPdfCard('Conference Details', 'https://jssateb.ac.in/assets/MCA-Conference_Details.pdf'),
          _buildPdfCard('Funded Projects', 'https://jssateb.ac.in/assets/mca-KCST-Project.pdf'),
          _buildPdfCard('Workshop Conducted', 'https://jssateb.ac.in/assets/MCA-Workshop_Seminar%20Conducted.pdf'),
          _buildPdfCard('Industrial Visit Details', 'https://jssateb.ac.in/assets/MCA-Industrial-visit-details.pdf'),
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
          'Master of Computer Applications (MCA)',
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
                        child: const Icon(Icons.terminal_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Master of Computer Applications (MCA)',
                              style: TextStyle(
                                fontSize: 16,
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
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg', 'MCA Department - Block A'),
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
                            'Block A • MCA Dept',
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
                          'assets/images/hod_bca.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_bca.png',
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
                              'Dr. Rohitaksha K',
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
                            Text('hodmca@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9632866601', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“Master of Computer Applications, Department aims at ensuring quality education through project-based and experiential learning. The Department focuses on shaping students towards cutting-edge technology as required by current IT industries and nurturing them to think innovatively to file Patents and Publications. The Department supports students to exhibit their talent to enrich their skills and ability. Students are motivated to become Entrepreneurs through conducting expert talks by diversified resource persons.”',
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
                    '• JSS Academy of Technical Education, Bengaluru offers Master of Computer Applications program (MCA) from the academic year 2022-23.\n\n'
                    '• Approved by AICTE, affiliated to VTU, Belagavi, and recognized by Govt. of Karnataka with state-of-the-art infrastructure and computing facilities.\n\n'
                    '• Current intake is 60 students over a duration of 2 years (4 Semesters).\n\n'
                    '• Curriculum designed by VTU focuses on Outcome Based Education (OBE) and emerging computing technologies with industry expert collaboration for course delivery and MoUs.',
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
                    '“To be an esteemed academic and research department by imparting Quality Education to build competent professionals and entrepreneurs.”',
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
                    '1. Adopt novel methodologies in the teaching-learning process for quality education through experiential learning.\n\n'
                    '2. Promote research and development activities, leading to publications, patents and start-ups.\n\n'
                    '3. Inculcate ethical values and leadership qualities among the students for a better society.',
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

            // 13 Sub-Sections as per MCA Department
            _buildPeoSection(),
            _buildPsoSection(),
            _buildPoSection(),
            _buildAboutMcaSection(),
            _buildWhyMcaSection(),
            _buildFacultySection(),
            _buildTechnicalStaffSection(),
            _buildSupportingStaffSection(),
            _buildCareerSection(),
            _buildRecruitersSection(),
            _buildInternshipsSection(),
            _buildCurriculumSection(),
            _buildCollaborationSection(),
            _buildAdditionalDetailsSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
