import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class NaacMember {
  final String slNo;
  final String name;
  final String role;
  final String department;
  final String designation;

  const NaacMember({
    required this.slNo,
    required this.name,
    required this.role,
    required this.department,
    required this.designation,
  });
}

class NaacDocLink {
  final String title;
  final String pdfUrl;
  final IconData icon;

  const NaacDocLink({
    required this.title,
    required this.pdfUrl,
    this.icon = Icons.picture_as_pdf_rounded,
  });
}

class NaacPage extends StatefulWidget {
  final String? initialCategory;

  const NaacPage({super.key, this.initialCategory});

  @override
  State<NaacPage> createState() => _NaacPageState();
}

class _NaacPageState extends State<NaacPage> {
  final Set<int> _expandedIndices = {0, 1};

  static const List<NaacDocLink> _naacDocuments = [
    NaacDocLink(
      title: 'CLICK HERE FOR AQAR 2022-23',
      pdfUrl: 'assets/pdf/AQAR-2022_2023.pdf',
      icon: Icons.analytics_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR INSTITUTE DECLARATION',
      pdfUrl: 'assets/pdf/JSSATEB_Declaration.pdf',
      icon: Icons.verified_user_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR CODE OF CONDUCT',
      pdfUrl: 'assets/pdf/Code-of-Conduct-Policy.pdf',
      icon: Icons.gavel_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR BEST PRACTICES',
      pdfUrl: 'assets/pdf/INSTITUTIONAL-BEST-PRACTICES.pdf',
      icon: Icons.stars_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR : Environmental Green Campus Policy',
      pdfUrl: 'assets/pdf/Environmental-Green-Campus-Policy.pdf',
      icon: Icons.eco_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR : Students Satisfaction Survey-2022-23',
      pdfUrl: 'assets/pdf/SSS-2022-23.pdf',
      icon: Icons.poll_rounded,
    ),
    NaacDocLink(
      title: 'CLICK HERE FOR : College Distinctiveness',
      pdfUrl: 'assets/pdf/College_Distinctivness.pdf',
      icon: Icons.emoji_events_rounded,
    ),
  ];

  static const List<NaacMember> _committeeMembers = [
    NaacMember(slNo: '1', name: 'Dr. P Mallu', role: 'Chairman', department: 'Office', designation: 'Principal'),
    NaacMember(slNo: '2', name: 'Dr. Rekha P M', role: 'Member', department: 'ISE', designation: 'Professor & Dean Academic'),
    NaacMember(slNo: '3', name: 'Dr. Sanjay Shekar N C', role: 'Member', department: 'Civil', designation: 'Associate Professor and HOD'),
    NaacMember(slNo: '4', name: 'Dr. Naidila Sadashiv', role: 'Member-Convener', department: 'ISE', designation: 'Professor'),
    NaacMember(slNo: '5', name: 'Dr. Manjunath B Talawar', role: 'Member', department: 'CSE', designation: 'Professor'),
    NaacMember(slNo: '6', name: 'Dr. Ramya M V', role: 'Member', department: 'RA', designation: 'Professor and HOD'),
    NaacMember(slNo: '7', name: 'Dr. K S Rajeshwari', role: 'Member', department: 'CSE', designation: 'Associate Professor'),
    NaacMember(slNo: '8', name: 'Dr. Usha S M', role: 'Member', department: 'ECE', designation: 'Associate Professor'),
    NaacMember(slNo: '9', name: 'Dr. Anuradha M G', role: 'Member', department: 'ECE', designation: 'Associate Professor'),
    NaacMember(slNo: '10', name: 'Dr. Lathamani B', role: 'Member', department: 'MBA', designation: 'Associate Professor'),
    NaacMember(slNo: '11', name: 'Mrs. Snehalatha N', role: 'Member', department: 'CSE', designation: 'Assistant Professor'),
    NaacMember(slNo: '12', name: 'Mrs. Mamatha G', role: 'Member', department: 'ISE', designation: 'Assistant Professor'),
    NaacMember(slNo: '13', name: 'Dr. Basamma Umesh Patil', role: 'Member', department: 'ISE', designation: 'Assistant Professor'),
    NaacMember(slNo: '14', name: 'Dr. Chamaraja N A', role: 'Member', department: 'Chemistry', designation: 'Assistant Professor'),
  ];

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

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'NAAC & IQAC Quality Cell',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Page Heading
                const Center(
                  child: Text(
                    'NATIONAL ASSESSMENT AND ACCREDITATION COUNCIL (NAAC)',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Institutional Quality Assurance Cell & NAAC Accreditation Framework',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 18),

                // NAAC Overview Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.stars_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 24,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'NAAC Overview',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        'National Assessment and Accreditation Council (NAAC) is an autonomous organization that was initiated by the University Grants Commission (UGC) in 1994. Its main objective is to assess and accredit all higher education institutions across the country and to make sure that a particular institute meets all the requirements. In this regard, JSSATEB is preparing SSR to apply for NAAC accreditation. Through this accreditation, JSSATEB intends to provide better academic exposures and even expand the possibility of placement opportunities with international companies. NAAC accreditation for JSSATEB also provides ease in foreign education for further studies.',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: JSSColors.textDark,
                          height: 1.55,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Committee Objectives Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.verified_user_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 24,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'NAAC Committee Objectives',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        'To strengthen the quality assurance processes of the Institution and to facilitate systematic preparedness for NAAC accreditation, quality assessments, academic and administrative audits, rankings and continuous quality improvement, the Institutional NAAC Committee is hereby constituted. The Committee shall work in coordination with the Internal Quality Assurance Cell (IQAC) and facilitate institution-wide quality assessment, documentation, monitoring and improvement activities in accordance with the applicable NAAC framework and other quality requirements.',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: JSSColors.textDark,
                          height: 1.55,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // NAAC Documents & PDF Links
                const Text(
                  'NAAC Reports, Declarations & Policies',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 12),

                ..._naacDocuments.map((doc) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ElevatedButton.icon(
                      onPressed: () => _openPdf(context, doc.title, doc.pdfUrl),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: JSSColors.primaryMaroon,
                        elevation: 1,
                        side: BorderSide(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: Icon(doc.icon, color: JSSColors.primaryMaroon, size: 20),
                      label: Text(
                        doc.title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 22),

                // Composition of the NAAC Committee Table
                const Text(
                  'Composition of the NAAC Committee',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Table(
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      columnWidths: const {
                        0: FixedColumnWidth(65),
                        1: FixedColumnWidth(190),
                        2: FixedColumnWidth(140),
                        3: FixedColumnWidth(110),
                        4: FixedColumnWidth(210),
                      },
                      border: TableBorder.all(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                      children: [
                        // Header Row
                        const TableRow(
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon,
                          ),
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              child: Text(
                                'SL. NO.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              child: Text(
                                'NAME',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              child: Text(
                                'ROLE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              child: Text(
                                'DEPARTMENT',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              child: Text(
                                'DESIGNATION',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Data Rows
                        ..._committeeMembers.asMap().entries.map((entry) {
                          final index = entry.key;
                          final member = entry.value;
                          final isEven = index % 2 == 0;

                          return TableRow(
                            decoration: BoxDecoration(
                              color: isEven ? Colors.white : JSSColors.background.withValues(alpha: 0.5),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: Text(
                                  member.slNo,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: JSSColors.textDark,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: Text(
                                  member.name,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: JSSColors.primaryMaroon,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: Text(
                                  member.role,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: JSSColors.textDark,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: Text(
                                  member.department,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: JSSColors.textDark,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: Text(
                                  member.designation,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                    color: JSSColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
