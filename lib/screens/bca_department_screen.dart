import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class BcaDepartmentScreen extends StatefulWidget {
  const BcaDepartmentScreen({super.key});

  @override
  State<BcaDepartmentScreen> createState() => _BcaDepartmentScreenState();
}

class _BcaDepartmentScreenState extends State<BcaDepartmentScreen> {
  final Set<String> _expandedSubSections = {};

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
            ['PEO-1', 'Graduates will be employed as competent software professionals or pursue higher education in Computer Applications and allied fields.'],
            ['PEO-2', 'Graduates will apply computing knowledge, analytical skills, and modern tools to design and develop innovative, quality software solutions.'],
            ['PEO-3', 'Graduates will demonstrate professionalism, ethical responsibility, effective communication, and teamwork in their professional and social environments.'],
            ['PEO-4', 'Graduates will engage in continuous learning, research, and entrepreneurial pursuits to adapt to evolving technologies.'],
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
            ['PSO-1', 'Application Development Competency: Ability to design, develop, and deploy web, mobile, and enterprise applications using contemporary programming languages, frameworks, and databases.'],
            ['PSO-2', 'Emerging Technology Adaptability: Ability to apply concepts of data analytics, cloud computing, and artificial intelligence/machine learning to build data-driven and intelligent solutions.'],
            ['PSO-3', 'Entrepreneurial & Professional Readiness: Ability to demonstrate entrepreneurial thinking, project management skills, and professional/ethical conduct to launch startups or excel in the IT industry.'],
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

  // 3. KNOWLEDGE AND ATTITUDE PROFILE (WK)
  Widget _buildWkSection() {
    return _buildSectionCard(
      title: 'KNOWLEDGE AND ATTITUDE PROFILE (WK)',
      icon: Icons.psychology_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(65), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Knowledge and Attitude Profile (WK)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          for (var wk in [
            ['WK-1', 'A systematic, theory-based understanding of the natural sciences applicable to the discipline and awareness of relevant social sciences.'],
            ['WK-2', 'Conceptually-based mathematics, numerical analysis, data analysis, statistics and formal aspects of computer and information science to support detailed analysis and modelling applicable to the discipline.'],
            ['WK-3', 'A systematic, theory-based formulation of engineering fundamentals required in the engineering discipline.'],
            ['WK-4', 'Engineering specialist knowledge that provides theoretical frameworks and bodies of knowledge for the accepted practice areas in the engineering discipline; much is at the forefront of the discipline.'],
            ['WK-5', 'Knowledge, including efficient resource use, environmental impacts, whole-life cost, re-use of resources, net zero carbon, and similar concepts, that supports engineering design and operations in a practice area.'],
            ['WK-6', 'Knowledge of engineering practice (technology) in the practice areas in the engineering discipline.'],
            ['WK-7', 'Knowledge of the role of engineering in society and identified issues in engineering practice in the discipline, such as the professional responsibility of an engineer to public safety and sustainable development.'],
            ['WK-8', 'Engagement with selected knowledge in the current research literature of the discipline, awareness of the power of critical thinking and creative approaches to evaluate emerging issues.'],
            ['WK-9', 'Ethics, inclusive behavior and conduct. Knowledge of professional ethics, responsibilities, and norms of engineering practice. Awareness of the need for diversity by reason of ethnicity, gender, age, physical ability etc. with mutual understanding and respect, and of inclusive attitudes.'],
          ])
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                Padding(padding: const EdgeInsets.all(8), child: Text(wk[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                Padding(padding: const EdgeInsets.all(8), child: Text(wk[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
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

  // 4. PROGRAM OUTCOMES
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
            ['PO-1', 'Engineering Knowledge: Apply knowledge of mathematics, natural science, computing, engineering fundamentals and an engineering specialization as specified in WK1 to WK4 respectively to develop to the solution of complex engineering problems..'],
            ['PO-2', 'Problem Analysis: Identify, formulate, review research literature and analyze complex engineering problems reaching substantiated conclusions with consideration for sustainable development. (WK1 to WK4)'],
            ['PO-3', 'Design/Development of Solutions: Design creative solutions for complex engineering problems and design/develop systems/components/processes to meet identified needs with consideration for the public health and safety, whole-life cost, net zero carbon, culture, society and environment as required. (WK5)'],
            ['PO-4', 'Conduct Investigations of Complex Problems: Conduct investigations of complex engineering problems using research-based knowledge including design of experiments, modelling, analysis & interpretation of data to provide valid conclusions. (WK8).'],
            ['PO-5', 'Engineering Tool Usage: Create, select and apply appropriate techniques, resources and modern engineering & IT tools, including prediction and modelling recognizing their limitations to solve complex engineering problems. (WK2 and WK6)'],
            ['PO-6', 'The Engineer and The World: Analyze and evaluate societal and environmental aspects while solving complex engineering problems for its impact on sustainability with reference to economy, health, safety, legal framework, culture and environment. (WK1, WK5, and WK7).'],
            ['PO-7', 'Ethics: Apply ethical principles and commit to professional ethics, human values, diversity and inclusion; adhere to national & international laws. (WK9)'],
            ['PO-8', 'Individual and Collaborative Team work: Function effectively as an individual, and as a member or leader in diverse/multi-disciplinary teams.'],
            ['PO-9', 'Communication: Communicate effectively and inclusively within the engineering community and society at large, such as being able to comprehend and write effective reports and design documentation, make effective presentations considering cultural, language, and learning differences'],
            ['PO-10', 'Project Management and Finance: Apply knowledge and understanding of engineering management principles and economic decision-making and apply these to one’s own work, as a member and leader in a team, and to manage projects and in multidisciplinary environments.'],
            ['PO-11', 'Life-Long Learning: Recognize the need for, and have the preparation and ability for i) independent and life-long learning ii) adaptability to new and emerging technologies and iii) critical thinking in the broadest context of technological change. (WK8)'],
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

  // 5. WHY BCA PROGRAM?
  Widget _buildWhyBcaSection() {
    return _buildSectionCard(
      title: 'WHY BCA PROGRAM?',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.computer_rounded,
            title: 'Strong Technical Foundation',
            description: 'Provides students with a robust foundation in computer science, programming, software development, database management, networking, and emerging technologies.',
          ),
          _buildResearchHighlight(
            icon: Icons.psychology_rounded,
            title: 'Practical & Analytical Skill Set',
            description: 'Combines theoretical knowledge with practical learning to develop essential problem-solving, analytical, communication, and technical skills.',
          ),
          _buildResearchHighlight(
            icon: Icons.school_rounded,
            title: 'Diverse Careers & Higher Studies',
            description: 'Prepares graduates for diverse IT career roles and provides a solid academic foundation for pursuing MCA, M.Sc. in Computer Science, MBA, and specialized programs.',
          ),
        ],
      ),
    );
  }

  // 6. CAREER OPPORTUNITIES
  Widget _buildCareerSection() {
    final careers = [
      'Software Developer',
      'Web Developer',
      'Mobile Application Developer',
      'Data Analyst',
      'Database Administrator',
      'System Administrator',
      'Network Administrator',
      'Cybersecurity Analyst',
      'Cloud Support Associate',
      'Software Tester',
      'Technical Support Executive',
    ];

    return _buildSectionCard(
      title: 'CAREER OPPORTUNITIES',
      icon: Icons.work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildResearchHighlight(
            icon: Icons.business_center_rounded,
            title: 'IT Sector & Global Employers',
            description: 'Open doors to wide career opportunities in IT companies, banks, educational institutions, government organizations, start-ups, and multinational corporations.',
          ),
          _buildResearchHighlight(
            icon: Icons.trending_up_rounded,
            title: 'Higher Education Pathways',
            description: 'Graduates may also pursue advanced degrees like MCA, M.Sc. in Computer Science, MBA, or specialized professional certifications.',
          ),
          const SizedBox(height: 12),
          const Text('Key Career Roles:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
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

  // 7. MAJOR COMPANIES RECRUITING BCA, MCA GRADUATES
  Widget _buildRecruitersSection() {
    final companies = [
      'Adobe', 'Amazon', 'IBM', 'Accenture', 'Flipkart', 'Cognizant', 'Wipro', 'Mindtree', 'TCS', 'Bosch', 'Infosys', 'Unisys', 'HCL', 'Mphasis'
    ];

    return _buildSectionCard(
      title: 'MAJOR COMPANIES RECRUITING BCA, MCA GRADUATES',
      icon: Icons.business_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Top multinational corporations and industry leaders actively recruiting our computing graduates:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(companies),
        ],
      ),
    );
  }

  // 8. COMPANIES OFFERING INTERNSHIPS WITH STIPEND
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
          _buildTextContent('Prestigious companies providing hands-on internship opportunities with attractive stipends:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(interns),
        ],
      ),
    );
  }

  // 9. INDUSTRY COLLABORATION FOR THE PROGRAM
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
          _buildTextContent('Strategic industry partnerships enabling cutting-edge training, joint workshops, and practical exposure:'),
          const SizedBox(height: 12),
          _buildCompanyGrid(collabs),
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
          'Bachelor of Computer Applications',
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
                        child: const Icon(Icons.laptop_chromebook_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Bachelor of Computer Applications (BCA)',
                              style: TextStyle(
                                fontSize: 17,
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
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg', 'BCA Department - Block A'),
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
                            'Block A • BCA Dept',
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
                    '“The department is committed to producing graduates equipped with strong programming skills, knowledge of application development, and expertise in emerging areas such as data analytics, cloud computing, and artificial intelligence. The department aims to nurture future software professionals who can effectively address the evolving needs of the IT industry while pursuing opportunities as entrepreneurs, innovators, and researchers.”',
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
                    '• Established in the year 2026 at JSS Academy of Technical Education (JSSATE), Bengaluru, with an annual intake of 60 students.\n\n'
                    '• Affiliated with Visvesvaraya Technological University (VTU), Belagavi, providing class-apart education with equal emphasis on infrastructure and faculty.\n\n'
                    '• Aims to be an epicentre for nurturing innovation, research, entrepreneurship, and building a strong pool of software talent for the IT industry.\n\n'
                    '• Curriculum focuses on software development, web & mobile applications, data analytics, cloud computing, and artificial intelligence.',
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
                    '“To be a Centre of Excellence in Computer Applications education, nurturing competent, ethical, and tailored professionals and entrepreneurs who can address real-world computing challenges.”',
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
                    '1. To provide a strong foundation in computing principles, programming, and application development through effective teaching-learning practices.\n\n'
                    '2. To foster research aptitude, innovative thinking, and entrepreneurial skills among students.\n\n'
                    '3. To inculcate professional ethics, communication skills, and a spirit of lifelong learning for successful careers in industry, academia, and society.',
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

            // 9 Sub-Sections as per BCA Department
            _buildPeoSection(),
            _buildPsoSection(),
            _buildWkSection(),
            _buildPoSection(),
            _buildWhyBcaSection(),
            _buildCareerSection(),
            _buildRecruitersSection(),
            _buildInternshipsSection(),
            _buildCollaborationSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
