import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class SupportStaff {
  final String name;
  final String designation;
  final String department;
  final String phone;
  final String email;

  const SupportStaff({
    required this.name,
    required this.designation,
    required this.department,
    required this.phone,
    required this.email,
  });
}

class SupportLink {
  final String title;
  final String url;
  final String type; // 'form', 'portal', 'pdf', 'tool'

  const SupportLink({
    required this.title,
    required this.url,
    required this.type,
  });
}

class SupportDetailSection {
  final String sectionTitle;
  final IconData icon;
  final List<Map<String, String>> keyValues;
  final List<String> bulletPoints;

  const SupportDetailSection({
    required this.sectionTitle,
    required this.icon,
    this.keyValues = const [],
    this.bulletPoints = const [],
  });
}

class SupportItem {
  final String id;
  final String title;
  final String category;
  final String subtitle;
  final IconData icon;
  final String overview;
  final String? location;
  final Map<String, String> quickStats;
  final List<SupportDetailSection> sections;
  final List<SupportStaff> staffDirectory;
  final List<SupportLink> links;
  final List<String> rulesAndGuidelines;

  const SupportItem({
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
    required this.rulesAndGuidelines,
  });
}

class StudentSupportPage extends StatefulWidget {
  final String? initialCategory;

  const StudentSupportPage({super.key, this.initialCategory});

  @override
  State<StudentSupportPage> createState() => _StudentSupportPageState();
}

class _StudentSupportPageState extends State<StudentSupportPage> {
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

  final List<SupportItem> _items = const [
    // 1. SCHOLARSHIPS (Exact website links matching website screenshot)
    SupportItem(
      id: 'scholarship',
      title: 'Scholarships & Financial Aid',
      category: 'Scholarships',
      subtitle: 'SSP • NSP • PMSSS • AICTE Yashasvi • JSSMVP Datti • Smile Foundation',
      icon: Icons.school_outlined,
      location: 'Accounts Section, JSSATEB',
      overview:
          'Scholarship facilities are available at JSSATEB for students under various schemes depending on merit and category. Refer to the official website links below for pre-matric/post-matric applications, AICTE Yashasvi, National Overseas, JSSMVP Datti reports, and student payment lists.',
      quickStats: {
        'SSP Portal': 'Post-Matric SC/ST/OBC/EWS',
        'NSP Portal': 'Central & Minority Schemes',
        'PMSSS': 'J&K Special Scholarship',
        'AICTE Schemes': 'Pragati, Saksham & Yashasvi',
        'Private Aid': 'Jindal & Smile Foundation',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Official Website Scholarship Schemes',
          icon: Icons.card_giftcard_outlined,
          bulletPoints: [
            'State Scholarship Portal (SSP): Post-Matric schemes for SC, ST, OBC, Brahmin EWS, Minority, and Disabled students.',
            'National Scholarship Portal (NSP): Central Sector Scheme (MHRD), Merit-cum-Means for Minorities (Muslim, Sikh, Jain, Christian).',
            'AICTE Pragati, Saksham & Yashasvi Schemes: Financial support for meritorious female students, specially-abled students, and degree candidates.',
            'AICTE Prime Minister Special Scholarship Scheme (PMSSS): Exclusively for admitted J&K students.',
            'Bihar Student Credit Card & Scholarship Scheme: State support for eligible students from Bihar.',
            'Jindal & Smile Foundation Scholarships: Merit-cum-need private financial support.',
            'Social Welfare System (SWS): Institutional category welfare support.',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Dr. D Mahesh Kumar',
          designation: 'Dean of Student Welfare',
          department: 'Professor, Dept. of ECE',
          phone: '+91-9448229773',
          email: 'maheshkumard@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Dr. Jayasimha S R',
          designation: 'Nodal Officer (NSP Portal)',
          department: 'Associate Professor, Dept. of MCA (Staff Room A106)',
          phone: '+91-80-28612565',
          email: 'jayasimhasr@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Dr. Sreenatha M',
          designation: 'Nodal Officer (SSP Portal)',
          department: 'Associate Professor, Dept. of CSE (Staff Room A107)',
          phone: '+91-80-28611702',
          email: 'sreenatham@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Mrs. Shyamala',
          designation: 'Scholarship Support',
          department: 'SDA, Accounts Section',
          phone: '+91-80-28612565',
          email: 'info@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'Pre-Matric, Post-Matric & Incentive Scheme Scholarship Applications for SC/ST Students (2026–27)',
          url: 'https://jssateb.ac.in/assets/Incentive Scheme Scholarship Applications for SCST Students (2026–27).jpeg',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE-Yashasvi-Scholarship-2026',
          url: 'https://jssateb.ac.in/assets/Yashasvi Scholarship Circular.jpg',
          type: 'pdf',
        ),
        SupportLink(
          title: 'National Overseas Scholarship Scheme (NOS) for ST Candidates (Selection Year 2026-27)',
          url: 'https://jssateb.ac.in/assets/ST_ Circular_Sudent Support Section.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE Scholarship/Fellowship Schemes',
          url: 'https://www.aicte.gov.in/schemes/students-development-schemes',
          type: 'portal',
        ),
        SupportLink(
          title: 'Scholarship Circulars',
          url: 'https://jssateb.ac.in/assets/Scholarship-Circulars.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Scholarship Report from 2023 to 2025',
          url: 'https://jssateb.ac.in/assets/Scholarship-Report-from-2023-to-2025.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE-Yashasvi-Scholarship-2024-25',
          url: 'https://jssateb.ac.in/assets/AICTE-Yashasvi-Scholarship-2026.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'JSSMVP Datti Report',
          url: 'https://jssateb.ac.in/assets/JSSMVP-Datti-Report.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Smile Foundation Scholarship 2025',
          url: 'https://jssateb.ac.in/assets/Smile-Foundation-Scholarship-2025.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Government Scholarship Details (Students List) (2025-26)',
          url: 'https://jssateb.ac.in/assets/2025-26_Students_Payment_List_Report_14-02-2026 09_33_16.xls',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Government Scholarship Details (Students List) (2024-25)',
          url: 'https://jssateb.ac.in/assets/2024-25_Students_Payment_List_Report_14-02-2026 09_45_05.xls',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Government Scholarship Details (Students List) (2023-24)',
          url: 'https://jssateb.ac.in/assets/2023-24_Students_Payment_List_Report_14-02-2026 10_18_52.xls',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Government and Institutions Scholarship Consolidated Details',
          url: 'https://jssateb.ac.in/assets/Govt-and-institutions-scholarship-Details(5.1.1& 5.1.2).pdf',
          type: 'pdf',
        ),
      ],
      rulesAndGuidelines: [
        'Apply exclusively through official government or institutional portals.',
        'Ensure Aadhaar seeding with bank account for Direct Benefit Transfer (DBT).',
        'Submit verified physical copies to Accounts Section before portal deadline.',
      ],
    ),

    // 2. MENTORING SCHEME
    SupportItem(
      id: 'mentoring',
      title: 'Faculty Mentoring Scheme',
      category: 'Mentoring',
      subtitle: '1:20 Mentor-Mentee Ratio • ~150 Faculty Mentors • 3000+ Mentees',
      icon: Icons.people_outline,
      location: 'Across All Academic Departments',
      overview:
          'The Mentoring Scheme at JSSATEB ensures the overall personality development of students. Over 3,000 students are mentored by approximately 150 faculty mentors across all departments, establishing a 1:20 mentor-mentee ratio.',
      quickStats: {
        'Mentor Ratio': '1 : 20 Students',
        'Faculty Mentors': '~150 Professors',
        'Mentees Covered': '3000+ Students',
        'Meetings / Sem': '3 Mandatory Meetings',
        'Scope': 'Academic & Personal Guidance',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Mentoring Process & Objectives',
          icon: Icons.alt_route_outlined,
          bulletPoints: [
            'Assignment: Faculty mentors are assigned ~20 students at the beginning of the 1st semester.',
            '4-Year Degree Continuity: The same mentor remains assigned to mentees throughout their degree program until graduation.',
            'Meeting Schedule: Mentors conduct 3 mandatory meetings per semester, held within 10 days following each Internal Assessment (IA) test.',
            'Individual Support: Mentors interact individually to address academic, personal, or career concerns.',
            'Parent Communication: IA test performance and attendance status are regularly communicated to parents.',
            'Remedial Classes: Mentors arrange additional tutorial and remedial classes for slow learners in consultation with HODs.',
            'Alumni Engagement: Mentors maintain long-term contact with graduates for career guidance, higher studies, and alumni meets.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        SupportLink(
          title: 'Official JSSATEB Mentoring Scheme Page',
          url: 'https://jssateb.ac.in/pview/mentoring_scheme',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Students must attend all 3 scheduled mentoring review sessions per semester.',
        'Academic or personal difficulties should be communicated promptly to the assigned mentor.',
      ],
    ),

    // 3. EXAMINATIONS & EVALUATION
    SupportItem(
      id: 'exam',
      title: 'Examinations & Continuous Evaluation (VTU Cell)',
      category: 'Exams & Fees',
      subtitle: '40:60 CIE & SEE Weightage • CBCS Grading Scale • SGPA & CGPA',
      icon: Icons.assignment_turned_in_outlined,
      location: 'VTU Examination Cell, JSSATEB',
      overview:
          'Semester End Examinations (SEEs) are conducted by Visvesvaraya Technological University (VTU), Belagavi. The institution follows VTU Choice Based Credit System (CBCS) rules with absolute grading (SGPA & CGPA) and a 40:60 CIE-to-SEE weightage ratio.',
      quickStats: {
        'CIE Weightage': '40 Marks Max',
        'SEE Weightage': '60 Marks Max',
        'Internal Tests': '3 IA Tests / Semester',
        'Lab SEE Ratio': '60:40 Weekly & Test',
        'Grading System': 'Choice Based Credit System',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Continuous Internal Evaluation (CIE) Rules',
          icon: Icons.fact_check_outlined,
          keyValues: [
            {'Theory Courses (Max 40 Marks)': '3 Tests (30 Marks avg) + Assignments/Quizzes (10 Marks)'},
            {'Practical Courses (Max 40 Marks)': 'Weekly Lab Records (60%) + Practical Test (40%)'},
            {'Drawing Courses (Max 40 Marks)': 'Assignments (24 Marks) + Drawing Test (16 Marks)'},
            {'Weightage Ratio': 'CIE : SEE = 40 : 60 (SEE scaled from 100 to 60)'},
          ],
        ),
        SupportDetailSection(
          sectionTitle: 'Choice Based Credit System (CBCS) & Grading Scale',
          icon: Icons.grade_outlined,
          bulletPoints: [
            'VTU Grading Scale: Letter Grades (O, S, A, B, C, D, E, F) mapped to Grade Points (10, 9, 8, 7, 6, 5, 4, 0).',
            'Passing Grade: Minimum grade point required is 4 (\'E\' Grade).',
            'Failing Grade (\'F\'): Reappearing and passing in subsequent attempts awards an \'E\' grade regardless of marks obtained.',
            'Semester End Examination (SEE): Theory and Practical SEEs are conducted for 100 marks and scaled down to 60.',
            'Hall Ticket Procedure: Students apply on VTU EMS portal; hall tickets are verified by HODs and distributed by departments.',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Mr. Nataraj D',
          designation: 'Office Superintendent',
          department: 'Examination Cell',
          phone: '+91-9482229499',
          email: 'examcell@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Mr. Jayashankar',
          designation: 'FDA',
          department: 'Examination Cell',
          phone: '+91-9449130849',
          email: 'jayashankar@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Mrs. Pushpa Deshpande',
          designation: 'SDA',
          department: 'Examination Cell',
          phone: '+91-9620350096',
          email: 'pushpadeshpande@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Mr. Prasannakumar H S',
          designation: 'Attender',
          department: 'Examination Cell',
          phone: '+91-9986422407',
          email: 'examcell@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'Official JSSATEB Examination Page',
          url: 'https://jssateb.ac.in/pview/exam',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Hall tickets are issued only upon maintaining 85% mandatory VTU attendance.',
        'Mobile phones and electronic gadgets are strictly prohibited inside examination halls.',
      ],
    ),

    // 4. ONLINE FEE PAYMENT
    SupportItem(
      id: 'fee_payment',
      title: 'Online Fee Payment Portal',
      category: 'Exams & Fees',
      subtitle: 'JSS Group DHI Portal • Razorpay • SBI Collect • Payment Guidelines',
      icon: Icons.payments_outlined,
      location: 'Accounts Section, JSSATEB',
      overview:
          'JSSATEB provides three official direct online payment portals for student tuition fees, college fees, and university examination fees as listed on jssateb.ac.in/pview/fee_payment.',
      quickStats: {
        'JSS Group DHI': 'Online Student Fee Portal',
        'Razorpay Link': 'Direct Razorpay Payment',
        'SBI Collect': 'SBI Online Banking Portal',
        'Refund Window': '10 - 15 Working Days',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Payment Guidelines & Refund Policy',
          icon: Icons.account_balance_outlined,
          bulletPoints: [
            'Verification: Verify successful transaction status and download receipt immediately.',
            'Failed Transactions: If amount is debited despite failure status, note down transaction ID and contact Accounts.',
            'Duplicate Payment: Submit bank statement proof to Finance Dept for refund processing within 10-15 working days.',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Accounts & Finance Desk',
          designation: 'Superintendent Accounts',
          department: 'Ground Floor, Admin Block',
          phone: '+91-80-28612565',
          email: 'accounts@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'JSS Group DHI Online Student Fee Payment Portal',
          url: 'https://jssgroup.dhi-edu.com/jssgroup_jssateb/#/paystudentfee/jssgroup_jssateb',
          type: 'portal',
        ),
        SupportLink(
          title: 'Razorpay Online Fee Payment Link',
          url: 'https://pages.razorpay.com/pl_CLo9D4oU10ArYB/view',
          type: 'portal',
        ),
        SupportLink(
          title: 'SBI Collect Online Fee Payment Portal',
          url: 'https://www.onlinesbi.sbi/sbicollect/icollecthome.htm?corpID=5786614',
          type: 'portal',
        ),
        SupportLink(
          title: 'Official JSSATEB Fee Payment Information Page',
          url: 'https://jssateb.ac.in/pview/fee_payment',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Always verify URL domain before entering banking credentials.',
        'Keep transaction receipts safe for end-of-year clearance.',
      ],
    ),

    // 5. MOOC - NPTEL & COURSERA
    SupportItem(
      id: 'mooc',
      title: 'MOOC Courses (NPTEL & Coursera)',
      category: 'MOOC (NPTEL & Coursera)',
      subtitle: 'NPTEL SWAYAM • Coursera for Campus • 4,163+ Enrollments • Certifications',
      icon: Icons.laptop_chromebook_outlined,
      location: 'Digital Library & CSE Dept',
      overview:
          'JSSATEB is an active IIT Madras NPTEL Local Chapter (Est. Dec 2016) and Coursera for Campus partner. Students and faculty access 1,200+ global courses, earn proctored certifications, and fulfill academic credit requirements.',
      quickStats: {
        'NPTEL Chapter': 'Est. Dec 26, 2016 (IIT Madras)',
        'Coursera Enrollments': '4,163 Total Enrollments',
        'Coursera Completers': '927 Verified Certificates',
        'Learners Hours': '10,264+ Learning Hours',
        'Digital Library': '8 GB NPTEL Video Cache',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'NPTEL & Coursera Local Chapter Highlights',
          icon: Icons.workspace_premium_outlined,
          bulletPoints: [
            'NPTEL SWAYAM: Offers 4, 8, and 12-week online courses with proctored exams at ₹1,000 per course.',
            'Coursera for Campus: Provided free access to 1,297 unique job-ready courses for students & faculty.',
            'Active South India Chapter: Recognized by IIT Madras for high student certification rates across engineering disciplines.',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Dr. Abhilash C B',
          designation: 'SPOC, NPTEL Local Chapter',
          department: 'Professor, Dept. of CSE (AI&ML)',
          phone: '+91-9986721751',
          email: 'abhilashcb@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Dr. Naveen N C',
          designation: 'Coursera Coordinator & HOD',
          department: 'Professor & HOD, Dept. of CSE',
          phone: '+91-9845603637',
          email: 'hodcse@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'SWAYAM NPTEL Official Portal',
          url: 'https://swayam.gov.in',
          type: 'portal',
        ),
        SupportLink(
          title: 'Coursera for Campus Portal',
          url: 'https://www.coursera.org',
          type: 'portal',
        ),
        SupportLink(
          title: 'Official JSSATEB NPTEL Page',
          url: 'https://jssateb.ac.in/pview/nptel',
          type: 'portal',
        ),
        SupportLink(
          title: 'Official JSSATEB Coursera Page',
          url: 'https://jssateb.ac.in/pview/coursera',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Proctored NPTEL exam registrations must be completed on SWAYAM before term deadline.',
        'Course certificates must be submitted to department coordinators for VTU activity credit mapping.',
      ],
    ),

    // 6. CULTURAL CREW & VERVE FEST
    SupportItem(
      id: 'cultural_crew',
      title: 'Cultural Crew & VERVE Techno-Cultural Fest',
      category: 'Cultural Crew',
      subtitle: 'Annual VERVE Fest • Dhwani Band • JSS RUN Marathon • Annual Fest Reports',
      icon: Icons.festival_outlined,
      location: 'Student Amenities Centre',
      overview:
          'JSSATEB Cultural Crew orchestrates campus life through VERVE—a premier 3-day techno-cultural fest—alongside Dhwani Band performances, JSS RUN Marathon, International Music Day (June 21st), and Kannada Rajyotsava.',
      quickStats: {
        'VERVE Fest': '3-Day Annual Fest',
        'Dhwani Band': 'Official Music Band',
        'JSS RUN': 'Annual City Marathon',
        'Music Day': 'Celebrated June 21st',
        'Events': '40+ Technical & Cultural Events',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'VERVE Fest & Flagship Events',
          icon: Icons.celebration_outlined,
          bulletPoints: [
            'VERVE Annual Fest: Paper Presentations, Coding, Fashion Show, Mr. & Ms. JSS, Battle of Bands, Gaming (CS:GO/FIFA), Dance & Drama.',
            'Dhwani Music Band: Performed at DD Chandana TV, Wonderla New Year, Sadhana School of Music, and state festivals.',
            'JSS RUN: Annual marathon drawing thousands of runners across Bengaluru every March/April.',
            'Kannada Rajyotsava: Vibrant cultural showcase with top Karnataka artists and traditional folk arts.',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        SupportLink(
          title: 'TECHNO Cultural Fest VERVE-24 Report (PDF)',
          url: 'https://jssateb.ac.in/assets/VERVE-24.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'TECHNO Cultural Fest VERVE-23 Report (PDF)',
          url: 'https://jssateb.ac.in/assets/VERVE-23.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'TECHNO Cultural Fest VERVE-21 Report (PDF)',
          url: 'https://jssateb.ac.in/assets/VERVE-21.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Official JSSATEB Cultural Crew Page',
          url: 'https://jssateb.ac.in/pview/cultural_crew',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Students must carry college ID cards to enter VERVE fest venues.',
        'Inter-college participants must register through the official VERVE event portal.',
      ],
    ),

    // 7. SOCIAL OUTREACH - NSS, AICTE, UBA, RED CROSS
    SupportItem(
      id: 'social_outreach',
      title: 'Social Outreach Programs (NSS, AICTE, UBA, Red Cross)',
      category: 'Social Outreach (NSS, AICTE, UBA, Red Cross)',
      subtitle: 'NSS Annual Reports • AICTE Guidelines & FAQ • 5 UBA Villages • Youth Red Cross PDF',
      icon: Icons.volunteer_activism_outlined,
      location: 'NSS & Social Outreach Cell',
      overview:
          'Comprehensive social impact umbrella uniting National Service Scheme (NSS motto: "Not Me But You"), Unnat Bharat Abhiyan (5 adopted villages), Youth Red Cross, and mandatory AICTE Activity Points.',
      quickStats: {
        'NSS Motto': '"Not Me But You"',
        'Blood Donation': '350+ Pints Collected',
        'UBA Villages': '5 Adopted Villages',
        'AICTE Points': '100 Points Mandatory (75 Lateral)',
        'Red Cross': 'Affiliated to IRCS Karnataka',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Outreach Wings & Adopted Villages',
          icon: Icons.handshake_outlined,
          bulletPoints: [
            'NSS Unit: Organizes annual special camps, Swachh Bharat drives, seed-ball planting, drug awareness walkathons, and blood donation drives.',
            'Unnat Bharat Abhiyan (UBA): Adopted 5 villages—Bettanapalya, Bheemanakuppe, Maragondanahalli, Ramohalli, and Challaghatta for rural tech intervention.',
            'Youth Red Cross (YRC): Organizes 350+ pint blood donation camps with Victoria Hospital & Lions Club.',
            'AICTE Activity Points: VTU mandatory requirement of 100 points for regular degree award (75 points for lateral entry).',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Dr. Girish N',
          designation: 'NSS Programme Officer',
          department: 'Assistant Professor, Dept. of Mathematics',
          phone: '+91-9900772521',
          email: 'girishn@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'NSS Annual Report 2025-26 (PDF)',
          url: 'https://jssateb.ac.in/assets/NSS_Annual_Report_2025_26.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'NSS Annual Report 2024-25 (PDF)',
          url: 'https://jssateb.ac.in/assets/NSS_Annual_Report_2024_25.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE Activities Complete List & Guidelines (PDF)',
          url: 'https://jssateb.ac.in/assets/AICTE_Activities_Complete_List_and_Guidelines.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE Activity Points FAQ Document (PDF)',
          url: 'https://jssateb.ac.in/assets/AICTE_Activity_Points_FAQ.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'AICTE SPICES Sanctioned Grant Letter (PDF)',
          url: 'https://jssateb.ac.in/assets/Sanctioned-Letter-from-AICTE.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Activities Conducted by Youth Red Cross Team (PDF)',
          url: 'https://jssateb.ac.in/assets/images/Youth-Red-Cross.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Official NSS Unit Page',
          url: 'https://jssateb.ac.in/pview/nss',
          type: 'portal',
        ),
        SupportLink(
          title: 'AICTE Activity Points Guidelines Page',
          url: 'https://jssateb.ac.in/pview/AICTE_Activity_Points',
          type: 'portal',
        ),
        SupportLink(
          title: 'Unnat Bharat Abhiyan (UBA) Page',
          url: 'https://jssateb.ac.in/pview/uba',
          type: 'portal',
        ),
        SupportLink(
          title: 'Youth Red Cross Society Page',
          url: 'https://jssateb.ac.in/pview/red_cross',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'NSS volunteers receive official activity certificates for 240 hours of community service.',
        'AICTE Activity Point reports must be uploaded to VTU portal before 8th-semester final SEE exams.',
      ],
    ),

    // 8. DATTI AWARDS & ACCIDENTAL INSURANCE
    SupportItem(
      id: 'datti_insurance',
      title: 'Datti Merit Awards & Accidental Insurance',
      category: 'Datti Awards & Insurance',
      subtitle: 'Merit Corpus Awards • ₹5 Lakh Parent Coverage • ₹2.5 Lakh Student Coverage',
      icon: Icons.military_tech_outlined,
      location: 'Accounts Section, JSSATEB',
      overview:
          'JSSATEB manages corpus fund awards established by generous donors (Datti Awards) for top-ranking students alongside a mandatory Students Group Accident Insurance Policy.',
      quickStats: {
        'Parent Coverage': '₹5,00,000 Accidental Death',
        'Student Coverage': '₹2,50,000 Dismemberment',
        'Medical Reimbursement': 'Up to ₹50,000 per accident',
        'Vishvesvarayya Datti': '₹12 Lakh Corpus Fund',
        'Siddappa Datti': '8th Sem Top Rankers',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Datti Awards Breakdown',
          icon: Icons.emoji_events_outlined,
          bulletPoints: [
            'Smt. Suvarnamma & Shri A N Vishvesvarayya Datti: ₹12 Lakh corpus awarding ₹10,000 each to 5 meritorious & needy students annually.',
            'Sri Siddappa Siddalingappa Datti: Awarded to top 2 rankers in 8th-semester university examinations.',
            'Sree Shivarathrishwara Datti: Awarded to top 2 rankers scoring highest average marks in 1st year (1st & 2nd semesters).',
          ],
        ),
        SupportDetailSection(
          sectionTitle: 'Group Accident Insurance Scheme',
          icon: Icons.health_and_safety_outlined,
          keyValues: [
            {'Parent Coverage': '₹5,00,000/- for accidental death of earning parent'},
            {'Student Coverage': '₹2,50,000/- for accidental death or dismemberment'},
            {'Medical Expense Limit': 'Up to ₹50,000/- per student per accident'},
            {'Premium': '₹500/- collected once during admission'},
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Mrs. Rekha',
          designation: 'FDA, Insurance Desk',
          department: 'Accounts Section, JSSATEB',
          phone: '+91-9964927370',
          email: 'accounts@jssateb.ac.in',
        ),
        SupportStaff(
          name: 'Mr. Nagendran',
          designation: 'Superintendent Accounts',
          department: 'Accounts Section, JSSATEB',
          phone: '+91-9742356375',
          email: 'nagendran@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'Official Datti Awards Page',
          url: 'https://jssateb.ac.in/pview/datti_awards',
          type: 'portal',
        ),
        SupportLink(
          title: 'Official Accidental Insurance Scheme Page',
          url: 'https://jssateb.ac.in/pview/accidental',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Accident claims must be submitted to the Accounts Section within 14 days of incident with hospital bills.',
      ],
    ),

    // 9. STUDENT CLUBS & PROFESSIONAL SOCIETIES
    SupportItem(
      id: 'student_clubs',
      title: 'Student Clubs & Professional Societies',
      category: 'Student Clubs',
      subtitle: 'IEEE • CSI • SAE • IETE • ISTE • Rotaract • Music & Arts',
      icon: Icons.groups_outlined,
      location: 'Student Amenities & Departments',
      overview:
          'Vibrant student ecosystem featuring departmental technical associations, IEEE Student Branch, CSI, SAE, IETE, ISTE, Rotaract Club, Fine Arts, and Sports teams.',
      quickStats: {
        'Technical Societies': 'IEEE, CSI, SAE, IETE, ISTE',
        'Cultural Clubs': 'Dhwani Music, Dance, Drama',
        'Social Clubs': 'Rotaract, NSS, Red Cross',
        'Department Clubs': 'Civil, Mech, ECE, CSE Forums',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Official Professional Bodies & Student Forums',
          icon: Icons.category_outlined,
          bulletPoints: [
            'IEEE Student Branch: Organizes national hackathons, paper presentations, and tech talks.',
            'CSI (Computer Society of India): Coding contests, software engineering workshops, and technical talks.',
            'SAE (Society of Automotive Engineers): Automotive design, electric vehicle projects, and BAJA competitions.',
            'IETE & ISTE Chapters: Electronics workshops, faculty development programs, and technical seminars.',
            'Department Forums: Elevate (CSE), Envision (ECE), Cipher (ISE), Dynamix (ME), Civitek (CV).',
          ],
        ),
      ],
      staffDirectory: [],
      links: [
        SupportLink(
          title: 'IEEE Student Branch Page',
          url: 'https://jssateb.ac.in/pview/ieee',
          type: 'portal',
        ),
        SupportLink(
          title: 'CSI Computer Society of India Page',
          url: 'https://jssateb.ac.in/pview/csi',
          type: 'portal',
        ),
        SupportLink(
          title: 'SAE Society of Automotive Engineers Page',
          url: 'https://jssateb.ac.in/pview/sae',
          type: 'portal',
        ),
        SupportLink(
          title: 'IETE Electronics Chapter Page',
          url: 'https://jssateb.ac.in/pview/iete',
          type: 'portal',
        ),
        SupportLink(
          title: 'ISTE Technical Education Chapter Page',
          url: 'https://jssateb.ac.in/pview/iste',
          type: 'portal',
        ),
        SupportLink(
          title: 'Official JSSATEB Student Club Main Portal',
          url: 'https://jssateb.ac.in/pview/student_club',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'New student club proposals must be submitted through HOD to Dean DSW for approval.',
      ],
    ),

    // 10. GRIEVANCES FORM & PARENT ACADEMIC STRESS SUPPORT
    SupportItem(
      id: 'grievances_stress',
      title: 'Grievance Redressal & Parent Stress Support',
      category: 'Grievances & Parent Support',
      subtitle: 'Online Students & Parents Grievances Google Forms • Parent Guidance Letter PDF',
      icon: Icons.psychology_outlined,
      location: 'Principal & Dean DSW Office',
      overview:
          'JSSATEB maintains official online Student & Parent Grievance Redressal Google Forms alongside institutional communications guiding parents on mitigating academic stress among engineering students.',
      quickStats: {
        'Student Grievance': 'Google Form Portal',
        'Parent Grievance': 'Google Form Portal',
        'CICC Complaints': 'Google Form Portal',
        'Parent Support PDF': 'Official Advisory Document',
        'Sexual Harassment Act': 'Workplace Act PDF',
      },
      sections: [
        SupportDetailSection(
          sectionTitle: 'Parent Support & Grievance Redressal',
          icon: Icons.family_restroom_outlined,
          bulletPoints: [
            'Letter to Parents PDF: Official advisory document issued by Principal urging parents to encourage open communication and reduce academic exam pressure.',
            'Sexual Harassment at Workplace Act PDF: Official statutory compliance document.',
            'Student Grievance Redressal: Online Google Form for academic, hostel, or campus infrastructure concerns directly reviewed by Principal & DSW.',
            'Parent Grievance Portal: Dedicated online Google Form for parents to submit feedback or concerns.',
            'CICC Complaints Link: Official online form for College Internal Complaints Committee.',
          ],
        ),
      ],
      staffDirectory: [
        SupportStaff(
          name: 'Grievance Redressal Committee',
          designation: 'Principal & DSW Office',
          department: 'Principal Office, JSSATEB',
          phone: '+91-80-28612565',
          email: 'principal@jssateb.ac.in',
        ),
      ],
      links: [
        SupportLink(
          title: 'Official JSSATEB Student Grievance Google Form',
          url: 'https://forms.gle/RfPiUmCjzLNzPMbj8',
          type: 'form',
        ),
        SupportLink(
          title: 'Official JSSATEB Parent Grievance Google Form',
          url: 'https://docs.google.com/forms/d/e/1FAIpQLSfucjw0BQupIqi39vESuI6fDWgCSkpz45kGYcj6pmXxZb7Q_w/viewform',
          type: 'form',
        ),
        SupportLink(
          title: 'Official JSSATEB CICC Complaints Google Form',
          url: 'https://forms.gle/RYJpFEme55RjaSnT6',
          type: 'form',
        ),
        SupportLink(
          title: 'Parent Advisory Letter on Mitigating Academic Stress (PDF)',
          url: 'https://jssateb.ac.in/assets/Letters-to-Parents-on-Mitigating-Academic-Stress-Among-Students.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Sexual Harassment at Workplace Act Document (PDF)',
          url: 'https://jssateb.ac.in/assets/Sexual-Harassment-at-Workplace-Act.pdf',
          type: 'pdf',
        ),
        SupportLink(
          title: 'Online Grievance Support (General)',
          url: 'https://jssateb.ac.in/pview/general',
          type: 'portal',
        ),
        SupportLink(
          title: 'Online Grievance Support (SC/ST/OBC)',
          url: 'https://jssateb.ac.in/pview/sc_st_obc',
          type: 'portal',
        ),
      ],
      rulesAndGuidelines: [
        'Student grievances submitted via form are treated with utmost confidentiality.',
        'Parents can request counseling support for students through Dean DSW office.',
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
      'Scholarships',
      'Mentoring',
      'Exams & Fees',
      'MOOC (NPTEL & Coursera)',
      'Cultural Crew',
      'Social Outreach (NSS, AICTE, UBA, Red Cross)',
      'Datti Awards & Insurance',
      'Student Clubs',
      'Grievances & Parent Support',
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
              'Student Support & Welfare',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
                fontSize: 16,
              ),
            ),
            Text(
              'JSSATE Bengaluru • Official Website Portal Data',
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
                  return _buildSupportItemCard(item);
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
                child: const Icon(Icons.volunteer_activism, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JSSATEB Student Support Hub',
                      style: JSSTypography.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Official website records, PDF documents & portals',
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
            'Comprehensive database containing 100% of official records extracted directly from jssateb.ac.in—including Scholarships (13 exact website links & PDFs), 1:20 Mentoring, VTU Academic Rules & CBCS, Direct Online Fee Payment Portals (DHI, Razorpay, SBI Collect), MOOCs (NPTEL & Coursera), VERVE Cultural Fest (VERVE-24/23/21 Report PDFs), Social Outreach (NSS Annual Reports, AICTE SPICES PDF, UBA, Red Cross PDF), Datti Awards, Accidental Insurance, Grievances Forms, and Parent Stress Advisory PDF.',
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
              _buildOverviewBadge(Icons.school, '13 Scholarship Links'),
              _buildOverviewBadge(Icons.people, '1:20 Mentoring'),
              _buildOverviewBadge(Icons.grade, 'VTU CBCS Rules'),
              _buildOverviewBadge(Icons.festival, 'VERVE Reports (PDF)'),
              _buildOverviewBadge(Icons.assignment, 'Grievance Google Forms'),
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

  Widget _buildSupportItemCard(SupportItem item) {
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
                'Nodal Officers & Support Contacts',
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
                'Official Forms, Portals & PDF Documents (Tap to Open)',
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
                              : link.type == 'form'
                                  ? const Color(0xFFF0FDF4)
                                  : JSSColors.goldenAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: link.type == 'pdf'
                                ? JSSColors.primaryMaroon.withValues(alpha: 0.4)
                                : link.type == 'form'
                                    ? const Color(0xFF16A34A)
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
                                    : link.type == 'form'
                                        ? const Color(0xFFDCFCE7)
                                        : JSSColors.goldenAccent.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                link.type == 'pdf'
                                    ? Icons.picture_as_pdf
                                    : link.type == 'form'
                                        ? Icons.assignment_outlined
                                        : Icons.open_in_new,
                                size: 18,
                                color: link.type == 'form' ? const Color(0xFF15803D) : JSSColors.primaryMaroon,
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
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: link.type == 'form' ? const Color(0xFF15803D) : JSSColors.primaryMaroon,
                                          ),
                                        ),
                                      ),
                                      if (link.type == 'pdf' || link.type == 'form')
                                        Container(
                                          margin: const EdgeInsets.only(left: 6),
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: link.type == 'form' ? const Color(0xFF15803D) : JSSColors.primaryMaroon,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            link.type == 'form' ? 'FORM' : 'PDF',
                                            style: const TextStyle(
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
                            Icon(Icons.open_in_new, size: 16, color: link.type == 'form' ? const Color(0xFF15803D) : JSSColors.primaryMaroon),
                          ],
                        ),
                      ),
                    ),
                  )),
            ],

            // Rules & Guidelines
            if (item.rulesAndGuidelines.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Important Rules & Guidelines',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 8),
              ...item.rulesAndGuidelines.map((rule) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.gavel_outlined, size: 14, color: JSSColors.goldenAccent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            rule,
                            style: const TextStyle(
                              fontSize: 12,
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
                isExpanded ? 'Hide Sub-Section Details' : 'View Full Details, Staff & PDFs',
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

  Widget _buildDetailSectionWidget(SupportDetailSection sec) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(sec.icon, size: 18, color: JSSColors.primaryMaroon),
              const SizedBox(width: 8),
              Text(
                sec.sectionTitle,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (sec.keyValues.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: JSSColors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: JSSColors.borderGrey),
              ),
              child: Column(
                children: sec.keyValues.map((kv) {
                  final entry = kv.entries.first;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.textMuted,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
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
                    ),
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
