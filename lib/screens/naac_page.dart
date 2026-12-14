import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class NaacStaff {
  final String name;
  final String designation;
  final String department;
  final String phone;
  final String email;

  const NaacStaff({
    required this.name,
    required this.designation,
    required this.department,
    required this.phone,
    required this.email,
  });
}

class NaacLink {
  final String title;
  final String url;
  final String type; // 'pdf', 'portal'

  const NaacLink({
    required this.title,
    required this.url,
    required this.type,
  });
}

class MeetingRow {
  final String slNo;
  final String date;
  final String circularTitle;
  final String circularUrl;
  final String minutesTitle;
  final String minutesUrl;

  const MeetingRow({
    required this.slNo,
    required this.date,
    required this.circularTitle,
    required this.circularUrl,
    required this.minutesTitle,
    required this.minutesUrl,
  });
}

class ReportRow {
  final String slNo;
  final String description;
  final String linkTitle;
  final String pdfUrl;

  const ReportRow({
    required this.slNo,
    required this.description,
    required this.linkTitle,
    required this.pdfUrl,
  });
}

class NaacDetailSection {
  final String sectionTitle;
  final IconData icon;
  final List<Map<String, String>> keyValues;
  final List<String> bulletPoints;

  const NaacDetailSection({
    required this.sectionTitle,
    required this.icon,
    this.keyValues = const [],
    this.bulletPoints = const [],
  });
}

class NaacItem {
  final String id;
  final String title;
  final String category;
  final String subtitle;
  final IconData icon;
  final String overview;
  final String? location;
  final Map<String, String> quickStats;
  final List<NaacDetailSection> sections;
  final List<NaacStaff> staffDirectory;
  final List<NaacLink> links;

  const NaacItem({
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

class NaacPage extends StatefulWidget {
  final String? initialCategory;

  const NaacPage({super.key, this.initialCategory});

  @override
  State<NaacPage> createState() => _NaacPageState();
}

class _NaacPageState extends State<NaacPage> {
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

  final List<MeetingRow> _meetingRows = const [
    MeetingRow(
      slNo: '1',
      date: '16-03-2024',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQACMeeting_circular.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/minutesof meeting_16march-2024.pdf',
    ),
    MeetingRow(
      slNo: '2',
      date: '06-10-2023',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/circular 6-10-23.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/meeting minutes_6-10-2023.pdf',
    ),
    MeetingRow(
      slNo: '3',
      date: '22-08-2023',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/circular 22-08-23.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/meeting minutes_22-8-2023.pdf',
    ),
    MeetingRow(
      slNo: '4',
      date: '26-07-2023',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/circular 26-7-23.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/meeting minutes_26-7-2023.pdf',
    ),
    MeetingRow(
      slNo: '5',
      date: '13-05-2023',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC-Meeting-Circular-1.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC-meeting-proceedings-13-5-23.pdf',
    ),
    MeetingRow(
      slNo: '6',
      date: '30-10-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_30-10-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_30-10-2021.pdf',
    ),
    MeetingRow(
      slNo: '7',
      date: '27-09-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_27-09-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_30-10-2021.pdf',
    ),
    MeetingRow(
      slNo: '8',
      date: '28-06-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_28-06-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_28-06-2021.pdf',
    ),
    MeetingRow(
      slNo: '9',
      date: '24-06-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_24-06-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_24-06-2021.pdf',
    ),
    MeetingRow(
      slNo: '10',
      date: '12-06-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_12-06-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_12-06-2021.pdf',
    ),
    MeetingRow(
      slNo: '11',
      date: '19-05-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_19-05-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_19-05-2021.pdf',
    ),
    MeetingRow(
      slNo: '12',
      date: '29-01-2021',
      circularTitle: 'Circular:Click Here to view',
      circularUrl: 'https://jssateb.ac.in/assets/IQAC_Meeting_Circular_29-01-2021.pdf',
      minutesTitle: 'Minutes of the Meeting:Click Here to view',
      minutesUrl: 'https://jssateb.ac.in/assets/IQAC_Proceedings of Meeting_29-01-2021.pdf',
    ),
  ];

  final List<ReportRow> _reportRows = const [
    ReportRow(
      slNo: '1',
      description: 'Annual Quality Assurance Report 2022-23',
      linkTitle: 'Click Here to view : AQAR Report',
      pdfUrl: 'https://jssateb.ac.in/assets/AQAR-2022_2023.pdf',
    ),
    ReportRow(
      slNo: '2',
      description: 'Strategic Plan 2021-2026',
      linkTitle: 'Click Here to view : Strategic Plan',
      pdfUrl: 'https://jssateb.ac.in/assets/Strategic-Plan-2021-26.pdf',
    ),
    ReportRow(
      slNo: '3',
      description: 'Students Satisfaction Survey 2023-24',
      linkTitle: 'Click Here to view : Students Satisfaction Survey',
      pdfUrl: 'https://jssateb.ac.in/assets/STUDENT-SATISFACTION-SURVEY-2023-24.pdf',
    ),
    ReportRow(
      slNo: '4',
      description: 'Students Satisfaction Survey 2022-23',
      linkTitle: 'Click Here to view : Students Satisfaction Survey',
      pdfUrl: 'https://jssateb.ac.in/assets/SSS-2022-23_Report.pdf',
    ),
    ReportRow(
      slNo: '5',
      description: 'Internal Quality Assurance Cell Anual Report 2022-23',
      linkTitle: 'Click Here to view : IQAC Anual Report 2022-23',
      pdfUrl: 'https://jssateb.ac.in/assets/IQAC Annual Reports.pdf',
    ),
    ReportRow(
      slNo: '6',
      description: 'Internal Quality Assurance Cell SUMMARY REPORT(2022-23)',
      linkTitle: 'Click Here to view : IQAC SUMMARY REPORT(2022-23)',
      pdfUrl: 'https://jssateb.ac.in/assets/IQAC Summary report 2022-2023.pdf',
    ),
    ReportRow(
      slNo: '7',
      description: 'Internal Quality Assurance Cell SUMMARY REPORT(2021-22)',
      linkTitle: 'Click Here to view : IQAC SUMMARY REPORT(2021-22)',
      pdfUrl: 'https://jssateb.ac.in/assets/IQAC-Summary-2021-2022.pdf',
    ),
    ReportRow(
      slNo: '8',
      description: 'Internal Quality Assurance Cell SUMMARY REPORT(2020-21)',
      linkTitle: 'Click Here to view : IQAC SUMMARY REPORT(2020-21)',
      pdfUrl: 'https://jssateb.ac.in/assets/IQAC-Summary-2020-2021.pdf',
    ),
    ReportRow(
      slNo: '9',
      description: 'Internal Quality Assurance Cell SUMMARY REPORT(Overall)',
      linkTitle: 'Click Here to view : IQAC SUMMARY REPORT(Overall)',
      pdfUrl: 'https://jssateb.ac.in/assets/IQAC-Summary.pdf',
    ),
  ];

  final List<NaacItem> _items = const [
    // 1. NAAC OVERVIEW & COMMITTEE
    NaacItem(
      id: 'naac_overview',
      title: 'NAAC Accreditation & Quality Committee',
      category: 'NAAC Overview',
      subtitle: 'Accreditation Criteria • Committee Composition • Policy Guidelines',
      icon: Icons.verified_outlined,
      location: 'IQAC Cell, Admin Block, JSSATEB',
      overview:
          'The National Assessment and Accreditation Council (NAAC) is an autonomous institution established by the UGC to assess and accredit higher education institutions in India. JSSATEB maintains rigorous quality standards across 7 core criteria.',
      quickStats: {
        'NAAC Accreditation': 'UGC Approved Framework',
        'IQAC Coordinator': 'Dr. Rekha P M (Prof. & HOD ISE)',
        'Committee Chairman': 'Dr. P Mallu (Principal)',
        'Criteria Monitored': '7 Core Quality Parameters',
      },
      sections: [
        NaacDetailSection(
          sectionTitle: 'NAAC Steering Committee Composition',
          icon: Icons.groups_outlined,
          keyValues: [
            {'1. Dr. P Mallu (Chairman)': 'Principal, JSSATE Bengaluru'},
            {'2. Dr. Rekha P M (Member)': 'Professor & Dean Academic'},
            {'3. Dr. Sanjay Shekar N C (Member)': 'Associate Professor & HOD Civil'},
            {'4. Dr. Naidila Sadashiv (Member-Convener)': 'Professor, Dept. of ISE'},
            {'5. Dr. Manjunath B Talawar (Member)': 'Professor, Dept. of CSE'},
            {'6. Dr. Ramya M V (Member)': 'Professor & HOD, Robotics & Auto'},
            {'7. Dr. K S Rajeshwari (Member)': 'Associate Professor, Dept. of CSE'},
            {'8. Dr. Usha S M (Member)': 'Associate Professor, Dept. of ECE'},
            {'9. Dr. Anuradha M G (Member)': 'Associate Professor, Dept. of ECE'},
            {'10. Dr. Lathamani B (Member)': 'Associate Professor, Dept. of MBA'},
            {'11. Dr. Chamaraja N A (Member)': 'Assistant Professor, Dept. of Chemistry'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        NaacLink(
          title: 'Code of Conduct Policy (PDF)',
          url: 'https://jssateb.ac.in/assets/Code-of-Conduct-Policy.pdf',
          type: 'pdf',
        ),
        NaacLink(
          title: 'Institutional Distinctiveness Document (PDF)',
          url: 'https://jssateb.ac.in/assets/College_Distinctivness.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 2. INTERNAL QUALITY ASSURANCE CELL (IQAC)
    NaacItem(
      id: 'iqac_cell',
      title: 'Internal Quality Assurance Cell (IQAC)',
      category: 'IQAC Cell',
      subtitle: 'Core Functions • Quality Benchmarks • Strategic Plan 2021–2026',
      icon: Icons.workspace_premium_outlined,
      location: 'IQAC Office, JSSATEB',
      overview:
          'The IQAC plans, guides, and monitors Quality Assurance (QA) and Quality Enhancement (QE) activities across the institution, establishing benchmarks for academic and administrative performance.',
      quickStats: {
        'Key Function': 'Setting Quality Objectives',
        'Action Plans': 'Comprehensive QA Monitoring',
        'Strategic Plan': '2021 – 2026 Roadmap',
        'External Expert': 'Prof. H S Guruprasad (BMSCE)',
      },
      sections: [
        NaacDetailSection(
          sectionTitle: 'IQAC Core Functions & Action Plans',
          icon: Icons.task_alt_outlined,
          bulletPoints: [
            'Setting Objectives: Delineates short-term and long-term quality objectives for academic and research advancement.',
            'Establishing Standards: Sets benchmarks for quality initiatives across departments and administrative sections.',
            'Developing Action Plans: Devises comprehensive action plans outlining steps required for institutional quality enhancement.',
            'Monitoring & Coordination: Actively monitors implementation of action plans and aligns departmental efforts.',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'IQAC Committee Composition Table',
          icon: Icons.badge_outlined,
          keyValues: [
            {'1. Dr. P Mallu': 'Principal (Chairman)'},
            {'2. Dr. Basavakumar K G': 'Joint Director TED, JSSMVP (Management Rep)'},
            {'3. Mr. Veeresh C S': 'Administrative Officer (Administration Member)'},
            {'4. Dr. Rekha P M': 'Professor & Dean – Academics'},
            {'5. Dr. Mahesh B': 'Professor & Dean – Research'},
            {'6. Dr. D Mahesh Kumar': 'Professor & Dean – Student Welfare'},
            {'7. Dr. Naidila Sadashiv': 'Professor, ISE (IQAC Coordinator)'},
            {'8. Mr. Thej Kumar': 'VP, Toyoda Gosei India (Industry Rep)'},
            {'9. Mr. H S Guruprasad': 'Professor CSE, BMSCE (External Academic Rep)'},
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        NaacLink(
          title: 'Strategic Plan 2021-2026 Document (PDF)',
          url: 'https://jssateb.ac.in/assets/Strategic-Plan-2021-26.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 3. IQAC LEADERSHIP, INSTITUTIONAL DECLARATION & CALENDAR
    NaacItem(
      id: 'iqac_leadership',
      title: 'IQAC Leadership, Institutional Declaration & Calendar',
      category: 'Leadership & Calendar',
      subtitle: 'Chairman Message • Strategic Objectives • Institutional Declaration & Calendar',
      icon: Icons.account_balance_outlined,
      location: 'Principal Office, JSSATEB',
      overview:
          'Institutional quality vision message from the Principal and IQAC Chairman alongside the official statutory Institute Declaration and IQAC Annual Calendar.',
      quickStats: {
        'Quality Vision': 'Outcome-Based Education',
        'Statutory Declaration': 'UGC / VTU Compliance',
        'Annual Calendar': 'IQAC Academic Calendar 2023',
        'Establishment': '18th December 2020',
      },
      sections: [
        NaacDetailSection(
          sectionTitle: 'Chairman\'s Message',
          icon: Icons.campaign_outlined,
          bulletPoints: [
            'As per National Assessment and Accreditation Council (NAAC) guidelines, every accredited Institution should establish an Internal Quality Assurance Cell (IQAC) as a post-accreditation quality sustenance measure. Since quality enhancement is a continuous process, the IQAC becomes a part of the Institution\'s system and works towards realization of the goals of quality enhancement and sustenance. JSSATEB-IQAC has formulated a procedure to build and ensure a quality culture at the Institute level to meet the varied requirements of the stakeholders. The motto of the IQAC is to achieve quality through continuous improvement with cooperation of all stakeholders. It will channelize and systematize the efforts of the Institute towards academic excellence.',
            'The IQAC works parallelly with academic and administrative departments across the Institute and is responsible for ensuring effective quality assurance policies and procedures to maintain academic standards. It manages key quality assurance processes including periodic internal and external reviews and audits, annual quality assurance reports, annual reports, environment audit reports, filing cases for university rankings and ratings, stakeholders’ feedback reports and any other responsibility entrusted by the university. The IQAC of JSSATE practices organizing seminars, webinars, open forums, special talks and other programmes for faculty, administrative staff and other stakeholders of the university to update, review and monitor the latest happenings in the academic disciplines. The activities under IQAC include preparation and revision of the Quality Manual, SOPs and Annual reports, Attendance automation, Examination and result system, and Training leading to quality improvement. Apart from these, IQAC engages in Audits, NBA & NAAC accreditation, Standardization of question papers, Stakeholder feedback analysis, and Improvement guidelines.',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'Objectives',
          icon: Icons.flag_outlined,
          bulletPoints: [
            'Development and application of quality benchmarks/parameters for various academic and administrative activities of the institution.',
            'Promote and facilitate various academic activities of the University and make them good practices.',
            'Facilitate the creation of a learner centric environment conducive to quality education.',
            'To act as a change agent in the institution so as to ensure quality.',
            'Initiate the implementation of feedback responses from all stakeholders on quality related institutional processes.',
            'Documentation of the various programmes/activities leading to quality improvement.',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'Strategies',
          icon: Icons.lightbulb_outline,
          bulletPoints: [
            'Ensure timely and efficient performance of academic and extracurricular activities.',
            'Maintain quality of academic and research activities.',
            'Ensure an error free evaluation procedure.',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'IQAC Establishment & Convener',
          icon: Icons.info_outline,
          bulletPoints: [
            'At JSSATE, Bengaluru, the Internal Quality Assurance Cell was established on 18th December 2020. The cell consists of members from academics (internal & external), industry, alumni and a student representative. Dr. Rekha P M, Professor & Head of Information Science & Engineering is the IQAC Coordinator & Member Convener.',
            '- Dr. P Mallu, Principal(I/C)',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'Institutional Declaration',
          icon: Icons.description_outlined,
          bulletPoints: [
            'Official statutory Institute Declaration document submitted to UGC, VTU, and NAAC.',
          ],
        ),
        NaacDetailSection(
          sectionTitle: 'Calendar',
          icon: Icons.calendar_month_outlined,
          bulletPoints: [
            'Official IQAC Academic Calendar governing annual quality reviews, audits, and meeting schedules.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        NaacLink(
          title: 'Institute Declaration Document (PDF)',
          url: 'https://jssateb.ac.in/assets/JSSATEB_Declaration.pdf',
          type: 'pdf',
        ),
        NaacLink(
          title: 'IQAC Academic Calendar 2023 (PDF)',
          url: 'https://jssateb.ac.in/assets/IQAC-CALENDER-2023.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 4. MEETING PROCEEDINGS & SUMMARY REPORTS
    NaacItem(
      id: 'meeting_proceedings',
      title: 'Meeting Proceedings & IQAC Summary Reports',
      category: 'Meeting Proceedings',
      subtitle: 'Annual Summary Reports • Quarterly Meeting Circulars & Minutes',
      icon: Icons.assignment_outlined,
      location: 'IQAC Conference Room, JSSATEB',
      overview:
          'IQAC conducts regular quarterly review meetings with internal and external committee members. Summary reports and meeting proceedings are published annually.',
      quickStats: {
        'Meetings Conducted': 'Quarterly Review Meetings',
        'Proceedings': 'Published Circulars & Minutes',
        'Summary Reports': '2021-22 to 2023-24 Reports',
      },
      sections: [],
      staffDirectory: [],
      links: [
        NaacLink(
          title: 'IQAC SUMMARY REPORT (2023-2024) (PDF)',
          url: 'https://jssateb.ac.in/assets/IQACSUMMARYREPORT(2023-2024).pdf',
          type: 'pdf',
        ),
        NaacLink(
          title: 'IQAC Summary Report 2022-2023 (PDF)',
          url: 'https://jssateb.ac.in/assets/IQAC%20Summary%20report%202022-2023.pdf',
          type: 'pdf',
        ),
        NaacLink(
          title: 'IQAC Summary Report 2021-2022 (PDF)',
          url: 'https://jssateb.ac.in/assets/IQAC-Summary.pdf',
          type: 'pdf',
        ),
      ],
    ),

    // 5. AQAR & REPORTS
    NaacItem(
      id: 'aqar_reports',
      title: 'AQAR & Institutional Reports Table',
      category: 'AQAR Reports',
      subtitle: 'Annual Quality Assurance Reports • Student Surveys • Green Campus Policy',
      icon: Icons.analytics_outlined,
      location: 'IQAC Cell & NAAC Portal',
      overview:
          'Comprehensive quality reports submitted annually to NAAC, including Annual Quality Assurance Reports (AQAR), Student Satisfaction Surveys (SSS), and Environmental Policies.',
      quickStats: {
        'AQAR 2022-23': 'Submitted to NAAC Portal',
        'Student Survey': '2023-24 SSS Report',
        'Green Policy': 'Environmental & Green Campus',
      },
      sections: [],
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
      'NAAC Overview',
      'IQAC Cell',
      'Leadership & Calendar',
      'Meeting Proceedings',
      'AQAR Reports',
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
              'NAAC & IQAC Quality Cell',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
                fontSize: 16,
              ),
            ),
            Text(
              'JSSATE Bengaluru • Quality Assurance Cell',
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
                  return _buildNaacItemCard(item);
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
                child: const Icon(Icons.verified, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JSSATEB Quality Assurance Hub',
                      style: JSSTypography.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Official Quality Records & Guidelines',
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
            'Comprehensive guide to NAAC Accreditation, IQAC Steering Committees, Strategic Plan 2021-2026, Institutional Declaration, Meeting Proceedings, AQAR Reports, Student Satisfaction Surveys, and Green Campus Policy at JSSATEB.',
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
              _buildOverviewBadge(Icons.verified, 'NAAC Accreditation'),
              _buildOverviewBadge(Icons.workspace_premium, 'IQAC Quality Cell'),
              _buildOverviewBadge(Icons.task_alt, 'AQAR Reports'),
              _buildOverviewBadge(Icons.event_note, 'Meeting Minutes'),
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

  Widget _buildNaacItemCard(NaacItem item) {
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

            // Special Table Widgets for specific items
            if (item.id == 'meeting_proceedings') _buildMeetingTableWidget(context),
            if (item.id == 'aqar_reports') _buildReportTableWidget(context),

            // Links & PDF Downloads
            if (item.links.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Official Quality Documents & Reports (Tap to Open)',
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

  Widget _buildMeetingTableWidget(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 14),
      decoration: BoxDecoration(
        color: JSSColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          border: TableBorder.all(
            color: JSSColors.goldenAccent.withValues(alpha: 0.5),
            width: 1.0,
          ),
          columnWidths: const {
            0: FixedColumnWidth(48),
            1: FixedColumnWidth(95),
            2: FixedColumnWidth(170),
            3: FixedColumnWidth(235),
          },
          children: [
            TableRow(
              decoration: BoxDecoration(
                color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              ),
              children: const [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Sl.No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Meeting Circular', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Meeting Proceedings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
              ],
            ),
            ..._meetingRows.map((row) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(row.slNo, style: const TextStyle(fontSize: 12, color: JSSColors.textDark)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(row.date, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () => _openPdf(context, 'Meeting Circular (${row.date})', row.circularUrl),
                        child: Text(
                          row.circularTitle,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC8382B),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () => _openPdf(context, 'Minutes of Meeting (${row.date})', row.minutesUrl),
                        child: Text(
                          row.minutesTitle,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC8382B),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildReportTableWidget(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 14),
      decoration: BoxDecoration(
        color: JSSColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          border: TableBorder.all(
            color: JSSColors.goldenAccent.withValues(alpha: 0.5),
            width: 1.0,
          ),
          columnWidths: const {
            0: FixedColumnWidth(48),
            1: FixedColumnWidth(230),
            2: FixedColumnWidth(260),
          },
          children: [
            TableRow(
              decoration: BoxDecoration(
                color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              ),
              children: const [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Sl.No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Click Here to Download/view', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: JSSColors.primaryMaroon)),
                ),
              ],
            ),
            ..._reportRows.map((row) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(row.slNo, style: const TextStyle(fontSize: 12, color: JSSColors.textDark)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(row.description, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: JSSColors.textDark)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () => _openPdf(context, row.description, row.pdfUrl),
                        child: Text(
                          row.linkTitle,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC8382B),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSectionWidget(NaacDetailSection sec) {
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

                  // Check if value contains URLs or multi-line link items
                  final regExp = RegExp(r'https?://\S+');
                  final matches = regExp.allMatches(rawVal).toList();
                  final hasUrl = matches.isNotEmpty;

                  if (hasUrl) {
                    final lines = rawVal.split('\n');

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
                            children: lines.map((line) {
                              final match = regExp.firstMatch(line);
                              if (match != null) {
                                final urlStr = match.group(0)!;
                                final titleText = line.replaceAll(urlStr, '').trim();

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 4.0),
                                  child: InkWell(
                                    onTap: () {
                                      if (urlStr.contains('.pdf')) {
                                        _openPdf(context, titleText.isNotEmpty ? titleText : entry.key, urlStr);
                                      } else {
                                        _launchURL(context, urlStr);
                                      }
                                    },
                                    child: Text(
                                      titleText.isNotEmpty ? titleText : urlStr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFC8382B),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 4.0),
                                child: Text(
                                  line,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: JSSColors.primaryMaroon,
                                  ),
                                ),
                              );
                            }).toList(),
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
