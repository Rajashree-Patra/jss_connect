import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class RoboticsAutomationDepartmentScreen extends StatefulWidget {
  const RoboticsAutomationDepartmentScreen({super.key});

  @override
  State<RoboticsAutomationDepartmentScreen> createState() => _RoboticsAutomationDepartmentScreenState();
}

class _RoboticsAutomationDepartmentScreenState extends State<RoboticsAutomationDepartmentScreen> {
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
            ['PEO - 1', 'To prepare our graduates with a strong foundation for growth in professional career; pursue higher studies and research in Robotics & Automation'],
            ['PEO - 2', 'To equip our graduates with the skills in the fields of Robotics & Automation'],
            ['PEO - 3', 'To mould our graduates in the area of entrepreneurship, leadership, communication, team work, professional approach and ethics.'],
            ['PEO - 4', 'To empower our graduates to stimulate life-long learning and inculcate professional growth in the field of Robotics & Automation'],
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
            ['PSO-1', 'Gain knowledge and acquire skills to develop automated systems for industrial /societal applications.'],
            ['PSO-2', 'Automate process /systems within realistic constraints.'],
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

  // 3. TEACHING FACULTY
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
                  'name': 'Dr. RAMYA.M.V',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Embedded Systems & IoT)',
                  'desig': 'Professor & Head',
                  'exp': '15',
                  'doj': '13-07-2022',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Profile-Dr.Ramya-M-V.pdf',
                  'email': 'hodrobotics@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Mr. K S MAHESH',
                  'qual': 'B.E., M.Tech., (Ph.D).\n(Maintenance Engineering)',
                  'desig': 'Assistant Professor',
                  'exp': '17',
                  'doj': '13-09-2012',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATEB_Faculty_Profile_KSMahesh.pdf',
                  'email': 'ksmahesh@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Ms. DEEKSHA B.S',
                  'qual': 'B.E., M.Tech.',
                  'desig': 'Assistant Professor',
                  'exp': '01',
                  'doj': '17-09-2025',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATEB_Faculty_Profile_Deeksha%20B%20S-RA.pdf',
                  'email': 'deekshabs@jssateb.ac.in'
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

  // 4. TECHNICAL STAFF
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
                {'no': '1', 'name': 'Mrs. Ranjani S N', 'qual': 'BE(E&C)', 'desig': 'Instructor', 'exp': '12', 'email': 'ranjanisn@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. Niranjan N S', 'qual': 'BE(ME)', 'desig': 'Foreman', 'exp': '11', 'email': 'niranjanns@jssateb.ac.in'},
                {'no': '3', 'name': 'Mr. Gurumurthy S S', 'qual': 'ITI (Fitter)', 'desig': 'Helper', 'exp': '14', 'email': 'gurumurthyss@jssateb.ac.in'},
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

  // 5. SUPPORTING STAFF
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
                {'no': '1', 'name': 'Mr. Gurumurthy S S', 'qual': 'SSLC', 'desig': 'Lab Helper', 'exp': '13', 'email': 'gurumurthyss@jssateb.ac.in'},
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

  // 6. CURRICULUM
  Widget _buildCurriculumSection() {
    return _buildSectionCard(
      title: 'CURRICULUM',
      icon: Icons.auto_stories_rounded,
      content: _buildTextContent(
        'The curriculum of the program includes fundamentals as well as advanced courses that focus on imparting the technical know-how to the students, promote their problem-solving skills and innovation of new technologies. The theoretical and hands-on contents designed beyond the curriculum are going to help students acquire various skills necessary for designing and developing automated systems. Industrial training programs are designed to equip the students with hands on training in the fields of Robotics, Human Machine Interface, Machine vision, Machine Learning, Artificial Intelligence, Natural Language Processing, MATLAB and Python programming. Students are encouraged to take part and exhibit their talents in building innovative Robot models at national and international level competitions.',
      ),
    );
  }

  // 7. PUBLICATIONS
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.article_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/images/ra/8.%20Publication%20Details1.pdf'),
        ],
      ),
    );
  }

  // 8. WHAT OPPORTUNITIES MIGHT IT LEAD TO?
  Widget _buildOpportunitiesSection() {
    final roles = [
      'Modelling and design',
      'Control engineer',
      'Automation testing engineer',
      'PLC and SCADA Engineer',
      'Robotic application developer (Robot Programmer)',
      'Quality and Production',
      'Process Engineer',
      'Hardware design engineer',
      'Operation & maintenance of robot and associated equipment',
    ];

    return _buildSectionCard(
      title: 'WHAT OPPORTUNITIES MIGHT IT LEAD TO?',
      icon: Icons.explore_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'With an increasing demand for automation in almost every industry, specialisation in Robotics & Automation has created job opportunities in research and industrial needs. The graduates of this program may start their career as:',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: roles.map((role) => Container(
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
                    role,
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

  // 9. FDPS/CONFERENCES/WORKSHOPS ORGANIZED
  Widget _buildFdpSection() {
    return _buildSectionCard(
      title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
      icon: Icons.event_note_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('FDPs / Conferences / Workshops Organized', 'https://jssateb.ac.in/assets/FDP-Conference-Workshop-Organised-RA.pdf'),
        ],
      ),
    );
  }

  // 10. DEPARTMENT FACILITIES
  Widget _buildFacilitiesSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT FACILITIES',
      icon: Icons.home_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Department Facility', 'https://jssateb.ac.in/assets/images/ra/17.%20Department%20Facilities1.pdf'),
          _buildPdfCard('Department Infrastructure Facility', 'https://jssateb.ac.in/assets/images/ra/4.%20INFRASTRUCTURE%20FACILITY.pdf'),
        ],
      ),
    );
  }

  // 11. STUDENT ACHIEVEMENTS
  Widget _buildStudentAchievementsSection() {
    return _buildSectionCard(
      title: 'STUDENT ACHIEVEMENTS',
      icon: Icons.emoji_events_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Student Achievements', 'https://jssateb.ac.in/assets/images/ra/7.%20STUDENT%20ACHIEVEMENTS.pdf'),
          _buildPdfCard('Internship Details', 'https://jssateb.ac.in/assets/images/ra/10.%20INTERNSHIP%20DETAILS.pdf'),
          _buildPdfCard('Industrial Visit', 'https://jssateb.ac.in/assets/INDUSTRIAL%20VISIT%20ORGANISED-RA.pdf'),
        ],
      ),
    );
  }

  // 12. DEPARTMENT ACHIEVEMENTS
  Widget _buildDepartmentAchievementsSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ACHIEVEMENTS',
      icon: Icons.workspace_premium_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('KSCST Sanctioned Projects', 'https://jssateb.ac.in/assets/images/ra/14.%20KSCST%20Sanctioned%20Project.pdf'),
          _buildPdfCard('Sponsorship Received', 'https://jssateb.ac.in/assets/SPONSORSHIP%20RECEIVED-RA.pdf'),
        ],
      ),
    );
  }

  // 13. SKILL LAB
  Widget _buildSkillLabSection() {
    return _buildSectionCard(
      title: 'SKILL LAB',
      icon: Icons.handshake_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Skill Lab', 'https://jssateb.ac.in/assets/images/ra/18.%20SKILL%20LAB.pdf'),
          _buildPdfCard('E-Yantra', 'https://jssateb.ac.in/assets/images/ra/11.%20E-Yantra.pdf'),
        ],
      ),
    );
  }

  // 14. IEEE-PROFESSIONAL BODIES
  Widget _buildIeeeSection() {
    return _buildSectionCard(
      title: 'IEEE-PROFESSIONAL BODIES',
      icon: Icons.hub_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('IEEE (Professional Bodies)', 'https://jssateb.ac.in/assets/images/ra/12.%20IEEE%20(Professional%20bodies).pdf'),
        ],
      ),
    );
  }

  // 15. PLACEMENT
  Widget _buildPlacementSection() {
    return _buildSectionCard(
      title: 'PLACEMENT',
      icon: Icons.trending_up_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Placement Details', 'https://jssateb.ac.in/assets/images/ra/15.%20Placement.pdf'),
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
          'Robotics and Automation',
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
                        child: const Icon(Icons.smart_toy_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Robotics & Automation',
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
                            'UG Program - Established in 2021 | Industry 4.0 & Smart Automation',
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
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg', 'Robotics & Automation Dept - Block A'),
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
                            'Block A • Robotics Dept',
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
                          'assets/images/hod_robotics.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_robotics.png',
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
                              'Dr. Ramya M V',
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
                            Text('hodrobotics@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9901624176', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“I warmly welcome you to the Department of Robotics and Automation at JSS Academy of Technical Education, Bengaluru. Robotics and Automation represent the future of engineering, transforming industries through intelligent machines, smart manufacturing, and autonomous systems. Our department is committed to nurturing innovative engineers equipped with interdisciplinary knowledge in robotics, artificial intelligence, control systems, and industrial automation. We emphasize experiential learning through modern laboratories, research initiatives, industry collaborations, internships, and student projects that solve real-world problems. Our goal is not only to impart technical knowledge but also to inspire creativity, ethical responsibility, teamwork, and lifelong learning. I encourage students to actively explore opportunities, participate in technical activities, and develop solutions that contribute positively to society. Together, let us build a future driven by innovation and intelligent automation.”',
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
                    '• Established in the year 2021 at JSSATEB to prepare students for the rapidly evolving world of intelligent machines and automated systems.\n\n'
                    '• Program focuses on developing skilled engineers capable of designing, building, and deploying robotic and automation solutions across industries.\n\n'
                    '• Curriculum blends mechanical design, electronics, control systems, artificial intelligence, machine vision, IoT, and industrial automation.\n\n'
                    '• Emphasis on hands-on learning through laboratories, industry projects, internships, and participation in national and international technical competitions.\n\n'
                    '• Trained to address real-world challenges in manufacturing, healthcare, agriculture, service robotics, and smart infrastructure for Industry 4.0.',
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
                    '“To be a Centre of excellence in the field of Robotics and Automation by emphasizing on quality education, training, research and inculcating human values to cater the needs of the industries and society.”',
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
                    '1. To equip the students with higher-order thinking and technical skills in Robotics and Automation through effective teaching learning methodologies.\n\n'
                    '2. To educate and train the students with state of art technologies, industry institute interaction and promote research in the field of Robotics and Automation.\n\n'
                    '3. To provide an ambience that facilitate self-learning, collaborative learning and acquire multidisciplinary knowledge.\n\n'
                    '4. To encourage the students by nurturing creativity and innovation to launch start-ups and promote entrepreneurship.',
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

            // 15 Sub-Sections
            _buildPeoSection(),
            _buildPsoSection(),
            _buildFacultySection(),
            _buildTechnicalStaffSection(),
            _buildSupportingStaffSection(),
            _buildCurriculumSection(),
            _buildPublicationsSection(),
            _buildOpportunitiesSection(),
            _buildFdpSection(),
            _buildFacilitiesSection(),
            _buildStudentAchievementsSection(),
            _buildDepartmentAchievementsSection(),
            _buildSkillLabSection(),
            _buildIeeeSection(),
            _buildPlacementSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
