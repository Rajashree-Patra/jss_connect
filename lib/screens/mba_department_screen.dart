import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class MbaDepartmentScreen extends StatefulWidget {
  const MbaDepartmentScreen({super.key});

  @override
  State<MbaDepartmentScreen> createState() => _MbaDepartmentScreenState();
}

class _MbaDepartmentScreenState extends State<MbaDepartmentScreen> {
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

  Widget _buildBlockImage() {
    return Image.asset(
      'assets/images/block_b.jpg',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        'assets/images/block_b.png',
        fit: BoxFit.cover,
        errorBuilder: (context, err1, st1) => Image.asset(
          'assets/images/physicsimg.jpg',
          fit: BoxFit.cover,
          errorBuilder: (context, err2, st2) => Container(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
            child: const Center(
              child: Icon(Icons.apartment_rounded, size: 40, color: JSSColors.primaryMaroon),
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

  Widget _buildRobustGalleryImage(String basePath) {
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
              child: Icon(Icons.image_rounded, size: 32, color: JSSColors.primaryMaroon),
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
            ['PEO - 1', 'Graduates will become management professionals by demonstrating knowledge, skills and attitude.'],
            ['PEO - 2', 'Graduate will exhibit the proficiency to provide solutions real world problems as a team in the cross-functional and cross cultural work environment.'],
            ['PEO - 3', 'Graduate will adopt leadership styles to deliver the results ethically and legally.'],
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

  Widget _buildPoText(String text) {
    return Text(
      text,
      style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
    );
  }

  // 2. PROGRAM OUTCOMES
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
            ['PO - 1', 'Apply knowledge of management theories and practices to solve business problems.'],
            ['PO - 2', 'Foster analytical and critical thinking abilities for data-based decision making and providing trivial solutions to business problems.'],
            ['PO - 3', 'Ability to develop value-based leadership for providing new products and services to the society.'],
            ['PO - 4', 'Ability to analyze, evaluate and communicate global, economic, legal and ethical aspects of business.'],
            ['PO - 5', 'Ability to work in niche projects economically, effectively and efficiently contributing to a team environment.'],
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

  // 3. DEPARTMENT ADVISORY BOARD / COMMITTEE
  Widget _buildDabSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
      icon: Icons.group_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The department Academic advisory committee comprises Principal, HOD, senior faculties, external academicians and an alumni member. The committee will review the academic quality and suggest improvements in the related areas.'),
          const SizedBox(height: 12),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {0: FixedColumnWidth(30), 1: FlexColumnWidth(2), 2: FlexColumnWidth(1.2)},
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('NAME WITH DESIGNATION', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('CATEGORY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var dab in [
                ['1', 'Dr. P Mallu\nPrincipal(I/C), JSSATE, Bengaluru\nE-mail: principal@jssateb.ac.in | Ph: 9480057349', 'Internal Academician\nChairman'],
                ['2', 'Dr. U Bhojanna\nProfessor & Head, Dept of MBA, RNSIT\nE-mail: bhojanna4u@gmail.com | Ph: 9945041548', 'External Academician\nMember'],
                ['3', 'Mr. Pandu Naik\nTalent Avenues, Founder, MD & Management Consultant\nE-mail: gpnaik5@gmail.com | Ph: 9243470110', 'Industry\nMember'],
                ['4', 'Mr. Nikhil, Alumni\nD-Mart India\nE-mail: nikil.suryanarayan@dmartindia.com | Ph: 9900596530', 'Alumni\nMember'],
                ['5', 'Ms. Dhavana B.S.\nMBA II Semester, JSSATE, Bengaluru\nE-mail: dhavanarukmini456@gmail.com | Ph: 8867245734', 'Student\nMember'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(dab[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.all(8), child: Text(dab[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(dab[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon, height: 1.3))),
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
            'PAC comprises: HOD as the chairman, Two Senior Faculty members as members and two conveners.',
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
                ['1', 'Dr. Lathamani B (Associate Professor)', 'Member Convener'],
                ['2', 'Dr. Chandrakala V G (Assistant Professor)', 'Member'],
                ['3', 'Mrs. Sowmya C U (Assistant Professor)', 'Member'],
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

  // 4. INFRASTRUCTURE AND FACILITIES
  Widget _buildInfrastructureSection() {
    final galleryItems = [
      {'title': 'Classroom: B005', 'asset': 'assets/images/mba_classroom_b005'},
      {'title': 'Classroom: B008', 'asset': 'assets/images/mba_classroom_b008'},
      {'title': 'Classroom: B009', 'asset': 'assets/images/mba_classroom_b009'},
      {'title': 'Library', 'asset': 'assets/images/mba_library'},
      {'title': 'HOD Cabin', 'asset': 'assets/images/mba_hod_cabin'},
      {'title': 'Faculty Cabins', 'asset': 'assets/images/mba_faculty_cabins'},
    ];

    return _buildSectionCard(
      title: 'INFRASTRUCTURE AND FACILITIES',
      icon: Icons.home_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            '• Excellent infrastructure with state-of-the-art equipment and laboratory facilities.\n\n'
            '• Spacious classrooms and a well-stocked department library.\n\n'
            '• Wi-Fi enabled campus available to students 24X7 throughout the year.',
          ),
          const SizedBox(height: 12),
          _buildResearchHighlight(
            icon: Icons.meeting_room_rounded,
            title: 'Classrooms',
            description: 'Spacious, well-designed classrooms fitted with digital teaching and learning facilities, available with 60 seating capacity.',
          ),
          _buildResearchHighlight(
            icon: Icons.local_library_rounded,
            title: 'Department Library',
            description: 'Exclusive library facility housing over 400 titles, supplemented by a centralized Digital Library facility.',
          ),
          _buildResearchHighlight(
            icon: Icons.menu_book_rounded,
            title: 'Reading Room',
            description: 'Dedicated reading room for students to explore newspapers and business magazines.',
          ),
          _buildResearchHighlight(
            icon: Icons.event_seat_rounded,
            title: 'Seminar Hall',
            description: 'Dedicated Seminar Hall with a seating capacity of 120 fitted with digital audio and video systems, alongside a central 250-seating seminar hall.',
          ),
          _buildResearchHighlight(
            icon: Icons.person_pin_rounded,
            title: 'Faculty Cabins',
            description: 'Individual faculty cabins facilitating private and productive student-faculty interactions.',
          ),
          _buildResearchHighlight(
            icon: Icons.groups_rounded,
            title: 'Discussion Space',
            description: 'Spacious discussion facility dedicated to collaborative student group work and brainstorming activities.',
          ),
          const SizedBox(height: 16),
          const Text('Photo Gallery', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: galleryItems.length,
            itemBuilder: (context, index) {
              final item = galleryItems[index];
              return InkWell(
                onTap: () => _openImageViewer(context, item['asset']!, item['title']!),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5), width: 1.2),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _buildRobustGalleryImage(item['asset']!),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        color: JSSColors.primaryMaroon,
                        child: Text(
                          item['title']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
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
                  'name': 'Dr. Pradeep M P',
                  'qual': 'B.E, MBA., Ph.D.',
                  'desig': 'Associate Professor and Head',
                  'exp': '20',
                  'doj': '07/07/2022',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/2026_Profile_Dr.%20Pradeep.M.P_MBA.pdf',
                  'email': 'pradeep.mudugur@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Dr. T S Nanjundeswaraswamy',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Organizational Behavior)',
                  'desig': 'Professor',
                  'exp': '12',
                  'doj': '18-9-08',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/MBA-Profile-TSN%202026.pdf',
                  'email': 'nswamy.ts@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Dr. Lathamani B',
                  'qual': 'M.Com., MBA., M.Phil, Ph.D.\n(Finance)',
                  'desig': 'Associate Professor',
                  'exp': '19',
                  'doj': '28/01/2008',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATEB-MBA-Profile-Dr.LathaMani.pdf.pdf',
                  'email': 'lathamanib@jssateb.ac.in'
                },
                {
                  'no': '4',
                  'name': 'Dr. Nagesha H G',
                  'qual': 'BBM, M.Com., MBA., Ph.D.',
                  'desig': 'Associate Professor',
                  'exp': '15',
                  'doj': '11/08/2022',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Profile_Teaching_Dr.%20Nagesha%20H%20G_MBA_Feb%202026.pdf',
                  'email': 'nageshahg@jssateb.ac.in'
                },
                {
                  'no': '5',
                  'name': 'Mrs. Sowmya C U',
                  'qual': 'BE, MBA, (Phd)\n(Human Resource Mgt)',
                  'desig': 'Assistant Professor',
                  'exp': '5',
                  'doj': '03/10/2016',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/MBA-Profile-Sowmya.C.U_Feb_2026.pdf',
                  'email': 'sowmyacu@jssateb.ac.in'
                },
                {
                  'no': '6',
                  'name': 'Mrs. Chaya J Swamy',
                  'qual': 'B.Sc, MBA, (Phd)\n(Human Resource Mgt)',
                  'desig': 'Assistant Professor',
                  'exp': '9',
                  'doj': '25/03/2017',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/MBA-Profile-Chaya.J.Swamy%202024.pdf',
                  'email': 'chayajswamy@jssateb.ac.in'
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
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {
          0: FixedColumnWidth(35),
          1: FlexColumnWidth(1.5),
          2: FlexColumnWidth(1.5),
          3: FlexColumnWidth(1.3),
        },
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
              Padding(padding: EdgeInsets.all(8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
              Padding(padding: EdgeInsets.all(8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
              Padding(padding: EdgeInsets.all(8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
            ],
          ),
          for (var tech in [
            {'no': '1', 'name': 'Mrs. Geetha B', 'qual': 'Diploma, M.Sc. (IT)', 'desig': 'Programmer'},
          ])
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                Padding(padding: const EdgeInsets.all(8), child: Text(tech['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                Padding(padding: const EdgeInsets.all(8), child: Text(tech['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                Padding(padding: const EdgeInsets.all(8), child: Text(tech['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                Padding(padding: const EdgeInsets.all(8), child: Text(tech['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
              ],
            ),
        ],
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
              for (var supp in [
                {'no': '1', 'name': 'Mr. Raghu K B', 'qual': 'DME', 'desig': 'Instructor', 'exp': '18', 'email': 'raghukb84@gmail.com'},
                {'no': '2', 'name': 'Mr. Puttananjappa', 'qual': 'MA(Kannada)', 'desig': 'Helper', 'exp': '21', 'email': 'puttananjappacs@gmail.com'},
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
          _buildTextContent('The department organizes Faculty Development Programs, Conferences, and Workshops to foster academic excellence and practical research skills in business management.'),
          const SizedBox(height: 12),
          _buildPdfCard('FDPs/Conferences/Workshops organized', 'https://jssateb.ac.in/assets/FDPS-CONFERENCES-WORKSHOPS-ORGANIZED%20MBA%20Feb%202026.pdf'),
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
          _buildTextContent(
            'Department publishes biannual newsletter “Samsmrithi”. This newsletter projects all the activities conducted during each semester in different verticals of teaching and learning, development and scholarly activities of student and faculty.',
          ),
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
            'VTU Research Centre in the Department of Management Studies was started in the year 2008-09 with provision for Ph.D (Part Time) with a specialization of Marketing, Finance and Human Resource. Since then, the research facility is available for research scholars to carry out research in their specific area. Students and research scholars are encouraged to take up interdisciplinary research in various domains of Business Administration. 4 research scholars have been awarded with PhD and 4 research scholars are pursuing research presently. Two professors are guiding 4 Ph.D. students in various fields presently. Open Seminars for Research Scholars are being conducted at regular intervals to assess their Research progress.',
          ),
          const SizedBox(height: 16),
          const Text('Research Guides and Areas Available for Ph.D. Programs:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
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
                  2: FlexColumnWidth(1.5),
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
                  for (var guide in [
                    ['1', 'Dr. Chandrakala V G', 'Marketing'],
                    ['2', 'Dr. Lathamani B', 'Finance'],
                    ['3', 'Dr. Pradeep M P', 'Marketing'],
                    ['4', 'Dr. Nagesha H G', 'Finance'],
                    ['5', 'Dr. T S Nanjundeswaraswamy', 'Human Resources'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(guide[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(guide[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(guide[2], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Scholars Pursuing Ph.D. under Research Guides:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 10),

          // Guide 1
          _buildScholarTable('Guide Name: Dr. T S Nanjundeswaraswamy', [
            ['1', 'Manoj B R', '1JS20PME02', '31.12.2021', 'Thesis Submitted'],
          ]),
          const SizedBox(height: 12),

          // Guide 2
          _buildScholarTable('Guide Name: Dr. Chandrakala V G', [
            ['1', 'MANJUSHRI S', '1JS21PBA01', 'November 2023', 'Yet to take Course work'],
          ]),
          const SizedBox(height: 12),

          // Guide 3
          _buildScholarTable('Guide Name: Dr. Lathamani B', [
            ['1', 'Sarah Merlyn', '1JS20PBA02', '31.12.2021', 'Comprehensive Viva Completed'],
            ['2', 'Ritesh Navalgund', '1JS20PBA04', '31.12.2021', 'Comprehensive Viva Completed'],
            ['3', 'Kamala G', '1JS20PBA05', '31.12.2021', 'Open Seminar 1 completed'],
            ['4', 'Ravindra V', '1J21SPBA02', '05.05.2023', 'Comprehensive Viva Completed'],
            ['5', 'Hemalatha', '1J22SPBA02', '12.1.2023', 'Comprehensive Viva Completed'],
          ]),
          const SizedBox(height: 12),

          // Guide 4
          _buildScholarTable('Guide Name: Dr. Pradeep M P', [
            ['1', 'Rachana D', '1JS20PBA03', '01.02.2024', 'Comprehensive Viva Completed'],
            ['2', 'Uday C R', '1JS22PBA02', '01.02.2024', 'Comprehensive Viva Completed'],
            ['3', 'Ramya N', '1JS23PBA02', '1.10.2024', 'Comprehensive Viva Completed'],
            ['4', 'B Vinod Kumar', '1JS23PBA01', '1.10.2024', 'Course Work Completed'],
          ]),
          const SizedBox(height: 12),

          // Guide 5
          _buildScholarTable('Guide Name: Dr. Nagesha H G', [
            ['1', 'Kavana', '1JS24PBA01', '31.05.2025', 'Course work Completed'],
            ['2', 'Shilpa A', '1JS24PBA02', '31.05.2025', 'Course work Completed'],
            ['3', 'Purushothama', '1J22SPBA03', '01.02.2024', 'Course work Completed'],
          ]),
        ],
      ),
    );
  }

  Widget _buildScholarTable(String guideTitle, List<List<String>> rows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(guideTitle, style: const TextStyle(color: JSSColors.textDark, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 700),
            child: Table(
              border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
              columnWidths: const {
                0: FixedColumnWidth(30),
                1: FlexColumnWidth(1.8),
                2: FlexColumnWidth(1.2),
                3: FlexColumnWidth(1.2),
                4: FlexColumnWidth(1.5),
              },
              children: [
                const TableRow(
                  decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                  children: [
                    Padding(padding: EdgeInsets.all(6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    Padding(padding: EdgeInsets.all(6), child: Text('Name of the Research Scholars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                    Padding(padding: EdgeInsets.all(6), child: Text('University Seat No', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                    Padding(padding: EdgeInsets.all(6), child: Text('Month & year of Reg.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                    Padding(padding: EdgeInsets.all(6), child: Text('Remarks', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  ],
                ),
                for (var r in rows)
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      Padding(padding: const EdgeInsets.all(6), child: Text(r[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                      Padding(padding: const EdgeInsets.all(6), child: Text(r[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                      Padding(padding: const EdgeInsets.all(6), child: Text(r[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      Padding(padding: const EdgeInsets.all(6), child: Text(r[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                      Padding(padding: const EdgeInsets.all(6), child: Text(r[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon))),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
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
          _buildTextContent('Institution’s Training & Placement Cell organizes soft skills programs, corporate mock interviews, and campus placements with strong support from alumni network.'),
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
                      Padding(padding: EdgeInsets.all(8), child: Text('2016-17', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2015-16', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['60', '60', '54', '57', '54', '51', '57', '36'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students placed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['35', '7', '5', '14', '7', '5', '4', '11'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Placement Details', 'https://jssateb.ac.in/assets/PLACEMENTS_MBA%20Feb-2026.pdf'),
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
          _buildTextContent('Students of the MBA department have excelled in Extra-curricular activities that are conducted in the department and students have participated and won prizes in many inter-college and university levels. The activities are listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/List%20of%20Activities_DMS_Feb_2026.pdf'),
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
          _buildTextContent('The department conducts co-curricular activities like student development programs, workshops, seminars to support the curriculum delivery. These events will give exposure in current Management areas and help the students to develop interpersonal, communication, team building, leadership and societal skills.'),
          const SizedBox(height: 12),
          _buildPdfCard('Events and Seminars / Workshops', 'https://jssateb.ac.in/assets/images/mba/EVENTS-AND-SEMINARS-%20WORKSHOPS.pdf'),
        ],
      ),
    );
  }

  // 14. INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING
  Widget _buildInnovationsSection() {
    return _buildSectionCard(
      title: 'INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('In addition to the chalk and board method of teaching the faculty adopt various methods of teaching such as flipped classroom, on site teaching, case study demonstration, seminar assignments, National Programme on Technology Enhanced Learning (NPTEL) video class room, demonstration through working models and flip grid assignment.'),
          const SizedBox(height: 14),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(35),
              1: FlexColumnWidth(2.5),
              2: FlexColumnWidth(1.8),
              3: FlexColumnWidth(1.5),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('Subject & Code', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Innovative / Novel Approach Practiced', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Learning Style', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var inn in [
                ['1', 'Principles of Management & Organizational Behavior (22MBA11)', 'Video Lectures/Flip Class', 'Case based learning'],
                ['2', 'Security Analysis and Portfolio Management (22MBAFM304)', 'Video Lectures', 'Case based learning'],
                ['3', 'Entrepreneurship Development (22MBA12)', 'Video Lectures', 'Activity based Learning'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Innovations in TLP', 'https://jssateb.ac.in/assets/Innovations_by_the_Faculty_in_Teaching_and_Learning_MBA%202024.pdf'),
        ],
      ),
    );
  }

  // 15. DISTINGUISHED ALUMNI
  Widget _buildAlumniSection() {
    return _buildSectionCard(
      title: 'DISTINGUISHED ALUMNI',
      icon: Icons.school_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Department of MBA has alumni of 1000+ and are working by contributing remarkably in professional, entrepreneurial and research segments. They are helping the students by providing assistance, training, Alumni experience sharing sessions, internships and placements. Some of the distinguished alumni are listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Distinguished Alumni', 'https://jssateb.ac.in/assets/images/mba/Distinguished_Alumni_MBA.pdf'),
        ],
      ),
    );
  }

  // 16. PUBLICATIONS
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.article_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Faculty and research scholars undertake research work in the area of Human Resource Management, Finance and Marketing. They are publishing Articles in reputed Journals / Conferences. Some of the quality publications are listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/Publication_MBA_Feb_2026.pdf'),
        ],
      ),
    );
  }

  // 17. ADDITIONAL DETAILS
  Widget _buildAdditionalDetailsSection() {
    return _buildSectionCard(
      title: 'ADDITIONAL DETAILS',
      icon: Icons.verified_user_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('DEPARTMENT NEWSLETTER July 2026', 'https://jssateb.ac.in/assets/SAMSMRITI_Volume%207_Issue1_July%202026_MBA.pdf'),
          _buildPdfCard('DEPARTMENT NEWSLETTER January 2026', 'https://jssateb.ac.in/assets/Samsmriti_Jan_2026.pdf'),
          _buildPdfCard('DEPARTMENT NEWSLETTER 2025', 'https://jssateb.ac.in/assets/SAMSMRITI_Volume%206_Issue1_July%202025.pdf'),
          _buildPdfCard('DEPARTMENT NEWSLETTER 2024', 'https://jssateb.ac.in/assets/_SAMSMRITI%20_Final%20_Jan%202024.pdf'),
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
          'Master of Business Administration (MBA)',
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
                        child: const Icon(Icons.trending_up_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Master of Business Administration (MBA)',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block B',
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

            // Department Featured Image Card (Block B)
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
                  onTap: () => _openImageViewer(context, 'assets/images/block_b', 'MBA Department - Block B'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildBlockImage(),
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
                            'Block B • MBA Dept',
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
                          'assets/images/hod_mba.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_mba.png',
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
                              'Dr. Pradeep.M.P',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Associate Professor & Head of the Department',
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
                            Text('hodmba@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9620992602', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department of Management Studies is dedicated to developing future-ready management professionals through academic excellence, industry relevance, and holistic learning. Since its inception, the department has consistently focused on delivering quality management education aligned with the evolving demands of the global business landscape. A key strength of the department lies in its highly qualified, experienced, and committed faculty team. Our faculty members bring a rich blend of academic expertise, industry exposure, research orientation, and continuous professional development through Faculty Development Programs (FDPs), certifications, and consultancy engagements. Their learner-centric approach, combined with practical insights, enables students to gain a deeper understanding of real-world business challenges. The curriculum is enriched with experiential and application-oriented learning practices, supported by initiatives such as corporate mentoring, industry interactions, industrial visits, management fests, student seminars, and research-focused workshops. These activities are designed to enhance critical thinking, problem-solving abilities, leadership skills, and innovation among students. The department also places strong emphasis on skill development in emerging domains such as business analytics, digital transformation, and research analytics. Structured training in communication, analytical reasoning, and interview readiness ensures that students are well-prepared to meet industry expectations. Beyond academic and professional competence, we are committed to nurturing ethical values, social responsibility, and a spirit of lifelong learning. Our objective is to shape not only successful managers but also responsible leaders who contribute meaningfully to organizations and society. At our department, we empower every student to transform potential into performance and confidently navigate the challenges of a dynamic and competitive world.”',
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

            // Department Overview Card (7-8 bullet points matching Mechanical screenshot style)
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
                    '• Established in the year 2004 at JSSATE, Bengaluru by JSSMVP founders towards social upliftment and mass education.\n\n'
                    '• Offers a 2-year Master of Business Administration (MBA) program and a recognized Ph.D. Research Centre.\n\n'
                    '• Affiliated to VTU Belagavi, approved by Govt. of Karnataka, and recognized by AICTE, New Delhi.\n\n'
                    '• Sanctioned intake of 60 students with a seat matrix of 50% from PGCET and 50% Management Quota.\n\n'
                    '• Outcome Based Education (OBE) practiced with dual specializations in Finance, Human Resource, and Marketing.\n\n'
                    '• Highly experienced faculty team consisting of Doctorates and active Ph.D. research scholars.\n\n'
                    '• Supported by Digital Library, Wi-Fi, fully furnished hostels, sports grounds, and active Training & Placement Cell.',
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
                    '“To be a centre of academic excellence in the area of management, nurturing innovation, research and entrepreneurship.”',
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
                    '1. Impart quality education in management through inclusive learning environment.\n\n'
                    '2. Instill the managerial skills, knowledge, attitude and abilities to sustain in the competitive business environment.\n\n'
                    '3. Inculcate leadership, innovativeness and entrepreneurship attributes to meet business challenges ethically and legally.',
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

            // 17 Sub-Sections as per MBA Department
            _buildPeoSection(),
            _buildPoSection(),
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
            _buildAdditionalDetailsSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
