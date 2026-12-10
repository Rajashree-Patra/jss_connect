import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class ResearchStaff {
  final String name;
  final String designation;
  final String department;
  final String phone;
  final String email;

  const ResearchStaff({
    required this.name,
    required this.designation,
    required this.department,
    required this.phone,
    required this.email,
  });
}

class ResearchLink {
  final String title;
  final String url;
  final String type; // 'pdf', 'portal'

  const ResearchLink({
    required this.title,
    required this.url,
    required this.type,
  });
}

class ResearchDetailSection {
  final String sectionTitle;
  final IconData icon;
  final List<Map<String, String>> keyValues;
  final List<String> bulletPoints;

  const ResearchDetailSection({
    required this.sectionTitle,
    required this.icon,
    this.keyValues = const [],
    this.bulletPoints = const [],
  });
}

class ResearchItem {
  final String id;
  final String title;
  final String category;
  final String subtitle;
  final IconData icon;
  final String overview;
  final String? location;
  final Map<String, String> quickStats;
  final List<ResearchDetailSection> sections;
  final List<ResearchStaff> staffDirectory;
  final List<ResearchLink> links;

  const ResearchItem({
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

class ResearchPage extends StatefulWidget {
  final String? initialCategory;

  const ResearchPage({super.key, this.initialCategory});

  @override
  State<ResearchPage> createState() => _ResearchPageState();
}

class _ResearchPageState extends State<ResearchPage> {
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

  final List<ResearchItem> _items = const [
    // 1. RESEARCH CENTER (Redone with exact requested headings)
    ResearchItem(
      id: 'research_center',
      title: 'Research Center & R&D Cell',
      category: 'Research Center',
      subtitle: 'VTU Recognized Research Centers • R&D Policy • Recognized Guides',
      icon: Icons.science_outlined,
      location: 'R&D Cell, Academic Block 1, JSSATEB',
      overview:
          'JSSATEB fosters an advanced research environment with VTU recognized research centers across engineering, management, and basic science departments. The R&D Cell coordinates funded research, doctoral programs, and interdisciplinary innovation.',
      quickStats: {
        'Research Centers': '11 VTU Approved Centers',
        'Ph.D Scholars': 'Full-Time & Part-Time',
        'R&D Dean': 'Dr. Mahesh B (Prof. Chemistry)',
        'Policy': 'VTU & AICTE R&D Framework',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'Why Research at JSSATEB?',
          icon: Icons.lightbulb_outline,
          bulletPoints: [
            'State-of-the-art laboratory testing infrastructure, computing clusters, and specialized department equipment.',
            'VTU recognized research supervisors and guides providing expert doctoral mentorship.',
            'Institutional seed grants and financial support for student and faculty research projects.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Objectives',
          icon: Icons.flag_outlined,
          bulletPoints: [
            'To promote impactful domain research, patent filings, and technology transfer.',
            'To encourage industrial consultancy and sponsored R&D projects from DST, AICTE, KSCST, and VGST.',
            'To facilitate peer-reviewed journal publications in high-impact Scopus and Web of Science indexed journals.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Research Committee',
          icon: Icons.groups_outlined,
          bulletPoints: [
            'Comprises Principal (Chairman), Dean R&D (Convener), HODs, and senior research professors.',
            'Evaluates internal research proposals, sanctions seed funding, and monitors doctoral research progress.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Research Policy & Guidelines',
          icon: Icons.policy_outlined,
          bulletPoints: [
            'Comprehensive R&D policy governing publication ethics, patent filing grants, and research integrity.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'University Recognized Research Guides',
          icon: Icons.supervisor_account_outlined,
          bulletPoints: [
            'Directory of qualified faculty members recognized by Visvesvaraya Technological University (VTU) as Ph.D guides.',
          ],
        ),
      ],
      staffDirectory: [
        ResearchStaff(
          name: 'Dr. Mahesh B',
          designation: 'Professor & Dean R&D',
          department: 'Department of Chemistry',
          phone: '+91-80-28612565',
          email: 'maheshb@jssateb.ac.in',
        ),
      ],
      links: [
        ResearchLink(
          title: 'Research Policy and Guidelines (PDF)',
          url: 'https://jssateb.ac.in/assets/JSSATEB_R&D policy.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'University Recognized Research Guides (PDF)',
          url: 'https://jssateb.ac.in/assets/University-Recognized-Research-Guides1.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Research Ethics Policy Document (PDF)',
          url: 'https://jssateb.ac.in/assets/Research-ethics.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Official JSSATEB Research Center Page',
          url: 'https://jssateb.ac.in/pview/research_center',
          type: 'portal',
        ),
      ],
    ),

    // 2. PUBLICATIONS (Exact website IRINS H-Index & Year-Wise Tables)
    ResearchItem(
      id: 'publications',
      title: 'Publications & IRINS Research Metrics',
      category: 'Publications',
      subtitle: 'Scopus • Web of Science • Department-Wise IRINS H-Index Data',
      icon: Icons.article_outlined,
      location: 'Central Library & IRINS Portal',
      overview:
          'JSSATEB tracks faculty research publications and citations via the Indian Research Information Network System (IRINS). Below is the exact department-wise IRINS H-Index and citation data from the official website.',
      quickStats: {
        'Top H-Index': 'ECE (16) & Mech (15)',
        'Highest Citations': 'ECE (1218 Citations)',
        'Chemistry H-Index': '14 (558 Citations)',
        'Scopus Publications': '355 ECE / 253 Mech',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'Department-Wise IRINS H-Index & Citations Data',
          icon: Icons.table_chart_outlined,
          keyValues: [
            {'Electronics & Communication (ECE)': 'H-Index: 16 | Pubs: 355 | Citations: 1218'},
            {'Mechanical Engineering (ME)': 'H-Index: 15 | Pubs: 253 | Citations: 864'},
            {'Chemistry Department': 'H-Index: 14 | Pubs: 128 | Citations: 558'},
            {'Information Science (ISE)': 'H-Index: 10 | Pubs: 204 | Citations: 553'},
            {'Computer Science & Engg (CSE)': 'H-Index: 9 | Pubs: 96 | Citations: 386'},
            {'Civil Engineering (CV)': 'H-Index: 7 | Pubs: 85 | Citations: 138'},
            {'Industrial Engg & Management': 'H-Index: 7 | Pubs: 116 | Citations: 227'},
            {'PG Dept of Management (MBA)': 'H-Index: 7 | Pubs: 34 | Citations: 135'},
            {'Physics Department': 'H-Index: 6 | Pubs: 42 | Citations: 182'},
            {'Mathematics Department': 'H-Index: 5 | Pubs: 114 | Citations: 71'},
            {'Electronics & Instrumentation': 'H-Index: 5 | Pubs: 151 | Citations: 79'},
            {'AI & Machine Learning (AI&ML)': 'H-Index: 5 | Pubs: 13 | Citations: 72'},
            {'Master of Computer Applications': 'H-Index: 1 | Pubs: 1 | Citations: 1'},
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Year-Wise Scopus & Web of Science Publications',
          icon: Icons.analytics_outlined,
          keyValues: [
            {'2025': '161 Scopus/WoS Journals | 73 Conference Papers'},
            {'2024': '115 Scopus/WoS Journals | 32 Conference Papers'},
            {'2023': '95 Scopus/WoS Journals | 31 Conference Papers'},
            {'2022': '84 Scopus/WoS Journals | 31 Conference Papers'},
            {'2021': '57 Scopus/WoS Journals | 18 Conference Papers'},
            {'2020': '68 Scopus/WoS Journals | 25 Conference Papers'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        ResearchLink(
          title: 'Official JSSATEB IRINS Research Portal',
          url: 'https://jssateb.irins.org',
          type: 'portal',
        ),
        ResearchLink(
          title: 'Official JSSATEB Publications Page',
          url: 'https://jssateb.ac.in/pview/publications',
          type: 'portal',
        ),
      ],
    ),

    // 3. NISP POLICY (With explicit side headings, short/long-term plans & provided text)
    ResearchItem(
      id: 'nisp',
      title: 'National Innovation and Startup Policy (NISP)',
      category: 'NISP Policy',
      subtitle: 'NISP 2019 • Short & Long Term Plans • Governance • Infrastructure',
      icon: Icons.lightbulb_outlined,
      location: 'NISP Innovation Cell, JSSATEB',
      overview:
          'National INNOVATION and STARTUP Policy 2019 for Students and Faculty provides a guiding framework to promote innovation, technology commercialization, and startup creation at JSSATEB.',
      quickStats: {
        'NISP Framework': 'MHRD / AICTE NISP 2019',
        'Budget Allocation': 'Min 1% Annual Institutional Budget',
        'Incubation': 'Pre-Incubation & IP Mentoring',
        'Semester Break': 'Permitted for Startup Founders',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'Short-Term Plan (1–2 Years)',
          icon: Icons.timer_outlined,
          bulletPoints: [
            'Promote entrepreneurial mindset through quarterly hackathons, innovation workshops, and IIC networking events.',
            'Establish dedicated pre-incubation facilities and allocate 1% annual budget for seed funding.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Long-Term Plan (3–5 Years)',
          icon: Icons.rocket_launch_outlined,
          bulletPoints: [
            'Create a self-sustaining campus incubation center with external venture capital partnerships.',
            'Facilitate technology transfer, patent licensing, and student/faculty spin-off startup enterprises.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Entrepreneurial Strategies & Implement Governance',
          icon: Icons.account_balance_outlined,
          bulletPoints: [
            'A minimum of 1% of the total annual budget of JSSATEB is allocated to fund innovation and startup related work via the Institutions\' Innovation Council (IIC).',
            'Individual autonomy and single-point quick decision making reduce hierarchical barriers to expedite startup growth.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Establishing State-of-the-Art Infrastructure Facilities',
          icon: Icons.domain_outlined,
          bulletPoints: [
            'Provides R&D pre-incubation and incubation facilities for students and faculty across all departments.',
            'Extends complete support for resource mobilization from DST, AICTE, MSME, IEDC, CSIR, MHRD, and private organizations.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Creating Innovation Pipeline & Guidance Framework',
          icon: Icons.alt_route_outlined,
          bulletPoints: [
            'Guides entrepreneurs to convert societal problem-solving ideas into commercial business models.',
            'Integrates education activities with enterprise platforms and places an Innovation Toolkit on the institutional homepage.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Norms Frame for Faculty & Students to Encourage Startups',
          icon: Icons.gavel_outlined,
          bulletPoints: [
            'Faculty Norms: Sabbatical leave / leave without pay permitted for faculty holding executive positions in startups (>3 months). Seniority and academic benefits are preserved.',
            'Student Norms: Students can use the Institute address to register companies, avail semester/year breaks for startups, and earn academic credits for business models.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Collaboration, Co-Creation & Knowledge Exchange',
          icon: Icons.handshake_outlined,
          bulletPoints: [
            'Partners with MSMEs, social enterprises, alumni, and industry bodies for co-creation of entrepreneurial programs and research exchanges.',
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Entrepreneurial Impact Assessment',
          icon: Icons.assessment_outlined,
          bulletPoints: [
            'Formulates well-defined evaluation parameters and KPIs to assess incubation progress and knowledge exchange initiatives.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        ResearchLink(
          title: 'National INNOVATION and STARTUP Policy 2019 Document (PDF)',
          url: 'https://jssateb.ac.in/assets/NationalInnovationPolicy.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Activities Conducted under NISP Cell Page',
          url: 'https://jssateb.ac.in/pview/startup_develop',
          type: 'portal',
        ),
      ],
    ),

    // 4. GRANTS & CONSULTANCY (Overflow glitch-free)
    ResearchItem(
      id: 'grants_consultancy',
      title: 'Research Grants & Consultancy Services',
      category: 'Grants & Consultancy',
      subtitle: 'Funded Projects • VGST • KSCST • AICTE • Department Consultancy Details',
      icon: Icons.monetization_on_outlined,
      location: 'R&D Cell & Department Labs',
      overview:
          'JSSATEB faculty undertake sponsored research projects from government agencies (AICTE, VTU, DST, KSCST, VGST) and provide professional consultancy solutions to government, public, and private sector industries.',
      quickStats: {
        'Funding Agencies': 'AICTE, VTU, DST, KSCST, VGST',
        'Consultancy 2024-25': '₹ 9,76,000.00 Total',
        'Consultancy 2023-24': '₹ 22,65,000.00 Total',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'Consultancy Details 2024-25',
          icon: Icons.receipt_long_outlined,
          keyValues: [
            {'1. Civil Engineering': '₹ 7,76,000.00'},
            {'2. Computer Science & Engg': '₹ 2,00,000.00'},
          ],
        ),
        ResearchDetailSection(
          sectionTitle: 'Consultancy Details 2023-24',
          icon: Icons.receipt_long_outlined,
          keyValues: [
            {'1. Civil Engineering': '₹ 12,15,000.00'},
            {'2. Computer Science & Engg': '₹ 3,00,000.00'},
            {'3. Electronics & Comm Engg': '₹ 7,00,000.00'},
            {'4. Master of Business Admin': '₹ 50,000.00'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        ResearchLink(
          title: 'Funded Projects List (PDF)',
          url: 'https://jssateb.ac.in/assets/Funded_Projects.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Consultancy Details 2026 Report (PDF)',
          url: 'https://jssateb.ac.in/assets/Consultancy details 2026.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Official JSSATEB Research Grants Page',
          url: 'https://jssateb.ac.in/pview/grants',
          type: 'portal',
        ),
        ResearchLink(
          title: 'Official JSSATEB Consultancy Page',
          url: 'https://jssateb.ac.in/pview/consultancy',
          type: 'portal',
        ),
      ],
    ),

    // 5. IPR CELL
    ResearchItem(
      id: 'ipr',
      title: 'Intellectual Property Rights (IPR Cell)',
      category: 'IPR Cell',
      subtitle: 'Patent Filing • Invention Disclosure • IPR Financial Support',
      icon: Icons.gavel_outlined,
      location: 'IPR Cell, Chemistry Dept',
      overview:
          'The IPR Cell at JSSATEB oversees patent filing, evaluation, copyrights, trademarks, and industrial designs. It conducts workshops and provides institutional financial support to encourage faculty and student patent filings.',
      quickStats: {
        'Focus': 'Patents, Copyrights, Trademarks',
        'Chairperson': 'Dr. P Mallu (Principal)',
        'R&D Lead': 'Dr. Mahesh B (Dean R&D)',
        'Financial Support': 'Institutional Patent Grant',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'IPR Cell Committee Members',
          icon: Icons.badge_outlined,
          keyValues: [
            {'1. Dr. P Mallu (Chairman)': 'Chemistry / Principal'},
            {'2. Dr. Mahesh B (Member)': 'Chemistry / Prof. & Dean R&D'},
            {'3. Dr. H.K. Pradeep (Member)': 'CS / Associate Professor'},
            {'4. Dr. Sanjaya Shekhar (Member)': 'CIVIL / Assoc. Prof'},
            {'5. Dr. Chamaraja N A (Member)': 'CHEMISTRY / Assistant Prof'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        ResearchLink(
          title: 'JSSATEB Invention Disclosure Guidelines (PDF)',
          url: 'https://jssateb.ac.in/assets/images/JSSATEB_Invention_Disclosure_Guidelines.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'FInancial Support From Institute (PDF)',
          url: 'https://jssateb.ac.in/assets/images/IPR-financial-support.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Official JSSATEB IPR Cell Page',
          url: 'https://jssateb.ac.in/pview/IPR',
          type: 'portal',
        ),
      ],
    ),

    // 6. IIC & APPLICATION FORM
    ResearchItem(
      id: 'iic_application',
      title: 'Institution\'s Innovation Council (IIC) & Doctoral Form',
      category: 'IIC & Application Form',
      subtitle: 'MoE IIC Council • Full-Time Research Scholars Application Form PDF',
      icon: Icons.assignment_outlined,
      location: 'IIC Innovation Cell, JSSATEB',
      overview:
          'JSSATEB IIC was established under MoE\'s Innovation Cell (MIC) to drive campus innovation, hackathons, and startup mentoring. Eligible candidates applying for full-time Ph.D research programs can download the application form below.',
      quickStats: {
        'MoE IIC Rating': 'Star Innovation Council',
        'Activities': 'Quarterly Innovation Fests',
        'Ph.D Application': 'Full-Time Research Scholars Form',
      },
      sections: [
        ResearchDetailSection(
          sectionTitle: 'IIC Objectives & Doctoral Application',
          icon: Icons.description_outlined,
          bulletPoints: [
            'IIC Role: Organizes hackathons, mentorship sessions, business plan competitions, and IP evaluation drives.',
            'Full-Time Research Scholars: Download the official university application form for Ph.D admission in VTU recognized research centers.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        ResearchLink(
          title: 'Application Form (Full Time Scholars) (PDF)',
          url: 'https://jssateb.ac.in/assets/Full-time research scholars application form.pdf',
          type: 'pdf',
        ),
        ResearchLink(
          title: 'Official JSSATEB IIC Innovation Portal',
          url: 'https://jssateb.ac.in/pview/IIC',
          type: 'portal',
        ),
      ],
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
      'Research Center',
      'Publications',
      'NISP Policy',
      'Grants & Consultancy',
      'IPR Cell',
      'IIC & Application Form',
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
              'Research & Development',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
                fontSize: 16,
              ),
            ),
            Text(
              'JSSATE Bengaluru • Official R&D Portal Data',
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
                  return _buildResearchItemCard(item);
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
                child: const Icon(Icons.biotech, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JSSATEB R&D Ecosystem',
                      style: JSSTypography.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Official website records, publications & patents',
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
            'Centralized R&D repository extracted directly from jssateb.ac.in—covering 11 VTU Recognized Research Centers, IRINS Departmental Publication Metrics, NISP Startup Policy, Funded Grants, Consultancy Services, Research Ethics PDF, IPR Cell Committee & Invention Guidelines, IIC Innovation Council, and Doctoral Application Form PDF.',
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
              _buildOverviewBadge(Icons.science, '11 Research Centers'),
              _buildOverviewBadge(Icons.article, 'IRINS Publications'),
              _buildOverviewBadge(Icons.lightbulb, 'NISP 2019 Policy'),
              _buildOverviewBadge(Icons.monetization_on, 'Grants & Consultancy'),
              _buildOverviewBadge(Icons.gavel, 'IPR Cell & Patents'),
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

  Widget _buildResearchItemCard(ResearchItem item) {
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
                'R&D Leadership & Contact Directory',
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
                                      decoration: TextDecoration.underline,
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
                                            decoration: TextDecoration.underline,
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
                'Official Research Documents & Portals (Tap to Open)',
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
                      onTap: () => _launchURL(context, link.url),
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
                            const Icon(Icons.open_in_new, size: 16, color: JSSColors.primaryMaroon),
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

  Widget _buildDetailSectionWidget(ResearchDetailSection sec) {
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
                          entry.value,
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
