import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class PlacementStaff {
  final String name;
  final String designation;
  final String department;
  final String phone;
  final String email;

  const PlacementStaff({
    required this.name,
    required this.designation,
    required this.department,
    required this.phone,
    required this.email,
  });
}

class PlacementLink {
  final String title;
  final String url;
  final String type; // 'pdf', 'portal'

  const PlacementLink({
    required this.title,
    required this.url,
    required this.type,
  });
}

class PlacementDetailSection {
  final String sectionTitle;
  final IconData icon;
  final List<Map<String, String>> keyValues;
  final List<String> bulletPoints;

  const PlacementDetailSection({
    required this.sectionTitle,
    required this.icon,
    this.keyValues = const [],
    this.bulletPoints = const [],
  });
}

class PlacementItem {
  final String id;
  final String title;
  final String category;
  final String subtitle;
  final IconData icon;
  final String overview;
  final String? location;
  final Map<String, String> quickStats;
  final List<PlacementDetailSection> sections;
  final List<PlacementStaff> staffDirectory;
  final List<PlacementLink> links;

  const PlacementItem({
    required this.id,
    required this.title,
    required this.category,
    required this.subtitle,
    required this.icon,
    required this.overview,
    this.location,
    required this.quickStats,
    required this.sections,
    required this.staffDirectory,
    required this.links,
  });
}

class PlacementsPage extends StatefulWidget {
  final String? initialCategory;

  const PlacementsPage({super.key, this.initialCategory});

  @override
  State<PlacementsPage> createState() => _PlacementsPageState();
}

class _PlacementsPageState extends State<PlacementsPage> {
  late String _selectedCategory;
  final Set<String> _expandedItemIds = {};

  Future<void> _launchURL(BuildContext context, String urlString) async {
    final Uri uri = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opening Link: $urlString'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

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

  final List<PlacementItem> _items = const [
    // 1. PLACEMENT OVERVIEW & STATISTICS
    PlacementItem(
      id: 'placement_overview',
      title: 'Training & Placement Cell Overview',
      category: 'Placement Overview',
      subtitle: 'Career Counseling • Corporate Selection Drives • Placement Reports',
      icon: Icons.business_center_outlined,
      location: 'Training & Placement Cell, Admin Block, JSSATEB',
      overview:
          'Training & Placement Cell is assisting students to build their career in companies in India and abroad. The well-structured infrastructure supports selection process like written tests, group discussions, pre-placement talks and interviews according to the needs of the companies.',
      quickStats: {
        'Computer Labs': '300 Systems & 150 Webcams',
        'Seminar Halls': '2 Halls (200 Capacity Each)',
        'Placement Officer': 'Dr. Sharana Basavana Gowda',
        'Recruitment Drives': 'Top MNCs & Product Firms',
      },
      sections: [
        PlacementDetailSection(
          sectionTitle: 'Vision & Mission',
          icon: Icons.visibility_outlined,
          bulletPoints: [
            'Vision: To evolve into a premier campus placement center empowering engineering students with technical competence, professional ethics, and corporate readiness.',
            'Mission: Facilitate campus placement opportunities with leading multinational corporations, organize continuous aptitude and soft-skill development programs, and cultivate strong industry-institute partnerships.',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Objectives & Activities of Training & Placement',
          icon: Icons.flag_outlined,
          bulletPoints: [
            'Counseling & Guidance: Plays a key role in counseling and guiding students for successful career entry.',
            'Aptitude & Analytical Skills: Conducts quantitative reasoning, verbal ability, and logical problem-solving training.',
            'Soft Skills & Communication: Trains students in workplace attitude, professional communication, and presentation skills.',
            'Group Discussions & Mock Interviews: Organizes interactive group sessions, leadership exercises, and panel mock interviews.',
            'Company-Specific Training: Industry veterans conduct specialized training sessions prior to campus recruitment drives by MNCs.',
            'Personality Workshops: Invites eminent management personalities for time management, memory enhancement, and personal growth workshops.',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Infrastructure & Facilities',
          icon: Icons.domain_outlined,
          bulletPoints: [
            'Computer Labs: Equipped with 300 systems and 150 webcams to conduct webcam proctored online assessment tests for smooth interview execution.',
            'Seminar Halls: Two spacious, well-equipped seminar halls accommodating 200 students each for pre-placement presentations and corporate talks.',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Placement Advisory Board & T&P Committee Members',
          icon: Icons.groups_outlined,
          keyValues: [
            {'Dr. P Mallu': 'Principal, JSSATE-Bengaluru'},
            {'Dr. Sharana Basavana Gowda': 'Training and Placement Officer'},
            {'Prof. Anandkumar R. Annigeri': 'Professor – Dept. of Mechanical Engg'},
            {'Mrs. Parameshwari': 'HR Team, NextFirst Engineering Technologies'},
            {'ER. Mohan Rao': 'Hon. Chairman, INSTRUCT, Bengaluru'},
            {'Mr. Girish Hiremath': 'Chief Operating Officer, GINSERV'},
            {'Mrs. Anitha Kale': 'Branch Manager, SIEC, Bengaluru'},
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Student & Alumni Testimonials',
          icon: Icons.rate_review_outlined,
          bulletPoints: [
            'Skanda Bharadwaj (ME-2019 Batch): "I work as a System Engineer in Infosys. JSSATEB has competent and capable faculty who are proactively involved to provide the very best for their students. Tie-ups with many prominent companies and software tools like CATIA and ANSYS prepare students for industry demands."',
            'Atishay M (EIE-2020 Batch): "Secured 4th rank in VTU for EIE and received job offers in 3 big MNCs. The placement training made my aptitude skill set very strong and HR interview prep was exceptionally supportive."',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Training & Development',
          icon: Icons.model_training_outlined,
          bulletPoints: [
            'Role & Counseling: The T & P Cell plays a key role in counseling and guiding students for successful career placement, bridging academic programs and professional employment.',
            'Aptitude & Soft Skills: Conducts aptitude analytical training, essential soft skills, communication, attitude, and leadership group discussion sessions.',
            'Interview Prep & Workshops: Conducts mock interviews and company-specific training by industry veterans before MNC visits, alongside personality development workshops.',
            'Expert Lectures & Industrial Tours: Arranges series of expert lectures with HODs to align with corporate expectations and executes professional industrial visits across India.',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Internships',
          icon: Icons.work_history_outlined,
          bulletPoints: [
            'Corporate Exposure: Provides students with practical learning opportunities and industry experience in leading R&D organizations, IT multinationals, and core engineering firms.',
            'Mandatory VTU Requirement: Facilitates mandatory 4 to 8 weeks internship training during term breaks to give students real-world corporate experience.',
          ],
        ),
      ],
      staffDirectory: [
        PlacementStaff(
          name: 'Dr. Sharana Basavana Gowda',
          designation: 'Training & Placement Officer',
          department: 'Training & Placement Cell',
          phone: '+91-9448771562',
          email: 'placements@jssateb.ac.in',
        ),
      ],
      links: [
        PlacementLink(
          title: 'List of Students Placed (2016-17 to 2020-21) (PDF)',
          url: 'https://jssateb.ac.in/assets/List-of-Students-Placed(2016-17-to-2020-21).pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: '5.2.2 ID Cards Document (PDF)',
          url: 'https://jssateb.ac.in/assets/5.2.2-ID-CARDS.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Placement Data - 2023 Batch Till Date (PDF)',
          url: 'https://jssateb.ac.in/assets/Placemetnt%20Data%20-%202023%20Batch%20Till%20Date..pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Placement Statistics 2022-2023 (PDF)',
          url: 'https://jssateb.ac.in/assets/2022-2023.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Placement Data - 2022 Batch (PDF)',
          url: 'https://jssateb.ac.in/assets/Placement%20Data-2022%20Batch.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Placement Statistics 2021-2022 (PDF)',
          url: 'https://jssateb.ac.in/assets/2021-2022.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 2. TRAINING PROGRAMMES
    PlacementItem(
      id: 'training_programmes',
      title: 'Training & Development Programmes',
      category: 'Training Programs',
      subtitle: 'Aptitude • Soft Skills • Coding • Year-Wise Training Schedule Table',
      icon: Icons.model_training_outlined,
      location: 'Training & Placement Cell Labs',
      overview:
          'The Training & Placement Cell organizes systematic training modules covering Quantitative Aptitude, Verbal Reasoning, Logical Reasoning, Soft Skills, C++, and Company-Specific Crackers across academic years.',
      quickStats: {
        '2023-24 Batch': '531 Students Trained (Seven Sense)',
        '2022-23 Batch': '654 Students Trained (Seven Sense)',
        '2021-22 Batch': '589 Students Trained (FACE)',
        'Scope': 'Expert Lectures & Industrial Tours',
      },
      sections: [
        PlacementDetailSection(
          sectionTitle: 'Year-Wise Training Programmes Table (2016-17 to 2023-24)',
          icon: Icons.table_chart_outlined,
          keyValues: [
            {'TRAINING PROGRAMMES IN 2023-24': 'Seven Sense Talent Solutions | Quantitative Aptitude, Verbal, C++, Soft Skills | 531 Students (06-03-2023 to 01-04-2023)'},
            {'TRAINING PROGRAMMES IN 2022-23': 'Seven Sense Talent Solutions | Aptitude, Reasoning, Resume Building, C++ | 654 Students (22-09-2022 to 09-10-2022)'},
            {'TRAINING PROGRAMMES IN 2021-22': 'Focus Academy (FACE) | Quantitative Aptitude, Verbal, Coding & Interview Skills | 589 Students (29-10-2021 to 13-11-2021)'},
            {'TRAINING PROGRAMMES IN 2019-20 (1)': 'Seventh Sense | 60 Hours Aptitude, Technical & Soft Skills | 130 Students (29-07-19 to 10-08-19)'},
            {'TRAINING PROGRAMMES IN 2019-20 (2)': 'Smart Training Resources | Aptitude, GD, Mock Interviews | 104 Students (30-07-19 to 11-08-19)'},
            {'TRAINING PROGRAMMES IN 2019-20 (3)': 'Focus Academy (FACE) | 66 Hours Comprehensive Online C++ & Aptitude | All Final Year Branches'},
            {'TRAINING PROGRAMMES IN 2019-20 (4)': 'JV Technologies | Webinar on "Future of Software Developers" (04-06-2020)'},
            {'TRAINING PROGRAMMES IN 2019-20 (5)': 'M/S Infosys | Online Aptitude & Company-Specific Assessment (15-04-2020)'},
            {'TRAINING PROGRAMMES IN 2018-19 (1)': 'J V Global | 60 Hours Aptitude & Soft Skills | 144 Students (09-07-18 to 18-07-18)'},
            {'TRAINING PROGRAMMES IN 2018-19 (2)': '10 Seconds | 60 Hours Aptitude, GD & Resume Writing | 220 Students (18-08-18 to 09-09-18)'},
            {'TRAINING PROGRAMMES IN 2017-18': 'Focus Academy (FACE) | 60 Hours C, C++, Data Structures, Accenture/Wipro Cracker | 353 Students (01-09-17 to 19-09-17)'},
            {'TRAINING PROGRAMMES IN 2016-17': 'Focus Academy (FACE) | 48 Hours Aptitude & C/C++ Data Structures | 393 Students (25-07-16 to 02-08-16)'},
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'Expert Lectures & Industrial Tours',
          icon: Icons.engineering_outlined,
          bulletPoints: [
            'Expert Lectures: Arranges expert series in consultation with HODs to familiarize students with industry expectations and practical applications.',
            'Industrial / Professional Tours: Coordinates corporate visits for pre-final & final year students across industrial hubs in India for real-world exposure.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [],
    ),

    // 3. INTERNSHIPS
    PlacementItem(
      id: 'internships',
      title: 'Internships & Industry Exposure',
      category: 'Internships',
      subtitle: 'Mandatory VTU Internships • Year-Wise Statistics PDFs',
      icon: Icons.work_history_outlined,
      location: 'Training & Placement Cell & Departments',
      overview:
          'Internships provide students with vital hands-on experience in corporate environments. Students undergo mandatory industrial internships during term breaks in leading R&D centers, IT multinationals, and core engineering industries.',
      quickStats: {
        '2023-24 Internships': 'Verified Batch Reports',
        '2022-23 Internships': 'Verified Batch Reports',
        '2021-22 Internships': 'Verified Batch Reports',
        '2020-21 Internships': 'Verified Batch Reports',
      },
      sections: [
        PlacementDetailSection(
          sectionTitle: 'Internship Guidelines & Objectives',
          icon: Icons.explore_outlined,
          bulletPoints: [
            'VTU Academic Requirement: Mandatory 4 to 8 weeks internship completion for degree award.',
            'Corporate Collaborations: Internships hosted at top MNCs, public sector undertakings (PSUs), and startup incubators.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        PlacementLink(
          title: 'Internship Statistics 2023-24 (PDF)',
          url: 'https://jssateb.ac.in/assets/Internship-2023-24.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Internship Statistics 2022-23 (PDF)',
          url: 'https://jssateb.ac.in/assets/Internship-2022-23.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Internship Statistics 2021-22 (PDF)',
          url: 'https://jssateb.ac.in/assets/Internship-2021-22.pdf',
          type: 'pdf',
        ),
        PlacementLink(
          title: 'Internship Statistics 2020-21 (PDF)',
          url: 'https://jssateb.ac.in/assets/Internship-2020-21.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 4. COMPETITIVE EXAMS
    PlacementItem(
      id: 'competitive_exams',
      title: 'Competitive Exams Support & JSSTICE',
      category: 'Competitive Exams',
      subtitle: 'Awareness Committee • JSSTICE Institute • National Exam Links Table',
      icon: Icons.school_outlined,
      location: 'Competitive Exams Awareness Cell, JSSATEB',
      overview:
          'To prepare engineering students for administrative and public sector recruitment, a dedicated Competitive Exams Awareness Committee guides students from 1st year B.E. onwards, backed by the prestigious JSSTICE training institute.',
      quickStats: {
        'JSSTICE Trained': '2,473 Candidates',
        'JSSTICE Officers': '403 Successful Officers',
        'Civil Services': '211 Union / 192 State KAS',
        'JSSTICE Phone': '9845055718',
      },
      sections: [
        PlacementDetailSection(
          sectionTitle: 'Competitive Exams Awareness Committee',
          icon: Icons.badge_outlined,
          keyValues: [
            {'Dr. P Mallu (Chairman)': 'Principal, JSSATEB'},
            {'Prof. Anandkumar R. Annigeri (Convenor)': 'Professor – Dept. of Mechanical Engg'},
            {'Dr. Sharana Basavana Gowda (Member)': 'Training & Placement Officer'},
            {'Mr. Manohar B S (Member)': 'Assistant Professor – Dept. of ECE'},
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'JSS Training Institute for Competitive Examination (JSSTICE)',
          icon: Icons.account_balance_outlined,
          bulletPoints: [
            'Pioneering institute established 25 years ago by His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji.',
            'Trained 2,473 candidates with 403 selected candidates serving as IAS, IPS, IRS, and KAS officers.',
            'Address: JSS College Campus, Jayanagar, Bengaluru | Phone: 9845055718 | Email: jsstc8@gmail.com',
          ],
        ),
        PlacementDetailSection(
          sectionTitle: 'List of Competitive Exams in India after Graduation Table',
          icon: Icons.list_alt_outlined,
          keyValues: [
            {'Civil Services Examination': 'http://upsc.gov.in/\nGraduates from any stream can apply for this exam.'},
            {'Indian Economic Service Examination': 'https://www.ies.gov.in/ies-aspirants.php\nStudents having a Bachelor’s Degree in Economics/Statistics can apply for the same.'},
            {'Indian Statistical Service Examination': 'http://upsc.gov.in/\nStudents having a background in Statistics can apply for the same.'},
            {'Combined Defence Services Examination (CDSE)': 'http://upsc.gov.in/'},
            {'National Defence Academy & Naval Academy Examination': 'http://upsc.gov.in/\nGraduates with Physics/Chemistry/Maths as their subjects can apply for this examination.'},
            {'Engineering Services Examinations': 'http://upsc.gov.in/\nEngineering Graduates can appear for this exams.'},
            {'Staff Selection for different Cadres': 'https://ssc.nic.in/\nGraduates in various disciplines can apply for the same.'},
            {'Exam for different posts through Reserve Bank of India Services Board': 'http://rbi.org.in/home.aspx\nGraduates in any discipline can apply for same.'},
            {'Exam for Development Officers and others through National Bank for Agriculture & Rural Development (NABARD)': 'https://www.nabard.org/default.aspx\nGraduates with specific percentage criteria can apply for this exam.'},
            {'Exam for Telecom Officers in the Department of Telecommunications': 'http://www.dot.gov.in'},
            {'GATE': 'https://gate.iitkgp.ac.in/\nEngineering Graduates are eligible to apply for this exam'},
            {'CEED': 'http://www.idc.iitb.ac.in/admissions/ceed-details.html\nStudents who have secured Graduation in BE/B.Tech/B.Arch'},
            {'NIFT Entrance Exam': 'http://www.nift.ac.in/\nB.F.Tech from NIFT or B.E/B.Tech from any University'},
            {'XAT': 'http://xatonline.net.in/\nCandidates must complete Graduation from a recognized University'},
            {'Recruitment to Karnataka state administrative jobs': 'http://kpsc.kar.nic.in/'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'All';
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Placement Overview',
      'Training Programs',
      'Internships',
      'Competitive Exams',
    ];

    final filteredList = _selectedCategory == 'All'
        ? _items
        : _items.where((f) => f.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: JSSColors.primaryMaroon),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Training & Placements',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
                fontSize: 16,
              ),
            ),
            Text(
              'JSSATE Bengaluru • Training & Placement Cell',
              style: TextStyle(
                fontSize: 11,
                color: JSSColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: JSSGeometricBackground(
        child: Column(
          children: [
            // Category Filter Bar
            Container(
              color: JSSColors.surfaceWhite.withValues(alpha: 0.9),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: categories.map((cat) {
                    final isSelected = _selectedCategory.toLowerCase() == cat.toLowerCase();
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text(cat),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : JSSColors.primaryMaroon,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        selectedColor: JSSColors.primaryMaroon,
                        backgroundColor: JSSColors.surfaceWhite,
                        side: BorderSide(
                          color: isSelected ? JSSColors.primaryMaroon : JSSColors.goldenAccent.withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = cat;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Items List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredList.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildOverviewCard();
                  }
                  final item = filteredList[index - 1];
                  return _buildPlacementItemCard(item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                ),
                child: const Icon(Icons.work, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JSSATEB Training & Placement Cell',
                      style: JSSTypography.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Corporate Placements, Training & Career Guidance',
                      style: TextStyle(
                        fontSize: 12,
                        color: JSSColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Centralized placement hub covering corporate placement drives, 300-system proctored labs, advisory board members, student testimonials, year-wise training programmes (2016-17 to 2023-24), internship reports, competitive exams support, and JSSTICE civil services institute details.',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: JSSColors.textDark,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _buildOverviewBadge(Icons.business_center, 'Corporate Placements'),
              _buildOverviewBadge(Icons.computer, '300 Proctored Systems'),
              _buildOverviewBadge(Icons.model_training, 'Year-Wise Training Table'),
              _buildOverviewBadge(Icons.school, 'JSSTICE Civil Services'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: JSSColors.goldenAccent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: JSSColors.primaryMaroon),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlacementItemCard(PlacementItem item) {
    final isExpanded = _expandedItemIds.contains(item.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.primaryMaroon,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: JSSColors.goldenAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Overview Text
          Text(
            item.overview,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: JSSColors.textDark,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),

          // Quick Stats Grid
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: JSSColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.borderGrey),
            ),
            child: Wrap(
              spacing: 12,
              runSpacing: 10,
              children: item.quickStats.entries.map((e) {
                return SizedBox(
                  width: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.key,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: JSSColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        e.value,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          if (item.location != null) ...[
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: JSSColors.primaryMaroon),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    item.location!,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: JSSColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          // Expandable Content
          if (isExpanded) ...[
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
            const SizedBox(height: 10),

            // Detailed Sections
            ...item.sections.map((sec) => _buildDetailSectionWidget(sec)),

            // Staff Directory
            if (item.staffDirectory.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Placement Officer & Contact Directory',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 10),
              ...item.staffDirectory.map((staff) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: JSSColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                staff.name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: JSSColors.primaryMaroon,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              staff.designation,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: JSSColors.goldenAccent,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          staff.department,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: JSSColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            InkWell(
                              onTap: () => _launchURL(context, 'tel:${staff.phone}'),
                              child: Row(
                                children: [
                                  const Icon(Icons.phone, size: 13, color: JSSColors.primaryMaroon),
                                  const SizedBox(width: 4),
                                  Text(
                                    staff.phone,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.bold,
                                      color: JSSColors.primaryMaroon,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (staff.email.isNotEmpty) ...[
                              const SizedBox(width: 14),
                              Expanded(
                                child: InkWell(
                                  onTap: () => _launchURL(context, 'mailto:${staff.email}'),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.email, size: 13, color: JSSColors.primaryMaroon),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          staff.email,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  )),
            ],

            // Links & PDF Downloads
            if (item.links.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Official Placement Statistics & Documents (Tap to Open)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 10),
              ...item.links.map((link) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        if (link.type == 'pdf' || link.url.contains('.pdf')) {
                          _openPdf(context, link.title, link.url);
                        } else {
                          _launchURL(context, link.url);
                        }
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: link.type == 'pdf'
                              ? const Color(0xFFFFF5F5)
                              : JSSColors.goldenAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: link.type == 'pdf'
                                ? JSSColors.primaryMaroon.withValues(alpha: 0.4)
                                : JSSColors.goldenAccent.withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: link.type == 'pdf'
                                    ? JSSColors.primaryMaroon.withValues(alpha: 0.1)
                                    : JSSColors.goldenAccent.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                link.type == 'pdf'
                                    ? Icons.picture_as_pdf
                                    : Icons.open_in_new,
                                size: 18,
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
                                          link.title,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                        ),
                                      ),
                                      if (link.type == 'pdf')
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
                                  const SizedBox(height: 2),
                                  Text(
                                    link.url,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      color: JSSColors.textMuted,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              link.type == 'pdf' ? Icons.remove_red_eye : Icons.open_in_new,
                              size: 16,
                              color: JSSColors.primaryMaroon,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )),
            ],

            const SizedBox(height: 10),
          ],

          // Toggle Expansion Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  if (isExpanded) {
                    _expandedItemIds.remove(item.id);
                  } else {
                    _expandedItemIds.add(item.id);
                  }
                });
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: JSSColors.primaryMaroon,
                side: const BorderSide(color: JSSColors.primaryMaroon, width: 1.2),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 20,
              ),
              label: Text(
                isExpanded ? 'Hide Sub-Section Details' : 'View Full Details & PDFs',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSectionWidget(PlacementDetailSection sec) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(sec.icon, size: 18, color: JSSColors.primaryMaroon),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  sec.sectionTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: JSSColors.primaryMaroon,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (sec.keyValues.isNotEmpty) ...[
            Container(
              decoration: BoxDecoration(
                color: JSSColors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              ),
              child: Table(
                border: TableBorder.all(
                  color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  width: 1.0,
                ),
                columnWidths: const {
                  0: FlexColumnWidth(5),
                  1: FlexColumnWidth(6),
                },
                children: sec.keyValues.map((kv) {
                  final entry = kv.entries.first;
                  final rawVal = entry.value;

                  // Check if value contains a URL
                  final regExp = RegExp(r'https?://\S+');
                  final match = regExp.firstMatch(rawVal);
                  final hasUrl = match != null;

                  if (hasUrl) {
                    final urlStr = match.group(0)!;
                    final lines = rawVal.split('\n');
                    var clickLine = lines.firstWhere((l) => l.contains('http'), orElse: () => rawVal);

                    // Remove (CLICK HERE): or (CLICK HERE) if present
                    clickLine = clickLine.replaceAll(RegExp(r'\(CLICK HERE\)\s*:?\s*', caseSensitive: false), '').trim();
                    if (clickLine.isEmpty) {
                      clickLine = urlStr;
                    }

                    final otherLines = lines.where((l) => !l.contains('http')).join('\n');

                    return TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.textMuted,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  if (urlStr.contains('.pdf')) {
                                    _openPdf(context, entry.key, urlStr);
                                  } else {
                                    _launchURL(context, urlStr);
                                  }
                                },
                                child: Text(
                                  clickLine,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFC8382B),
                                  ),
                                ),
                              ),
                              if (otherLines.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  otherLines,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w500,
                                    color: JSSColors.textDark,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    );
                  }

                  return TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          entry.key,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: JSSColors.textMuted,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          rawVal,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: JSSColors.primaryMaroon,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],

          if (sec.bulletPoints.isNotEmpty) ...[
            ...sec.bulletPoints.map((bp) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Icon(Icons.check_circle_outline, size: 14, color: JSSColors.goldenAccent),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          bp,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: JSSColors.textDark,
                            height: 1.4,
                          ),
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
}
