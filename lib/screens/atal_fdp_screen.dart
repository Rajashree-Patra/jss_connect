import 'dart:async';
import 'dart:io';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class AtalFdpScreen extends StatelessWidget {
  const AtalFdpScreen({super.key});

  Future<void> _openPdfAsset(BuildContext context, String label, String fileName) async {
    try {
      final byteData = await rootBundle.load('assets/pdf/$fileName');
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(
          byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

      final result = await OpenFilex.open(tempFile.path);
      if (result.type != ResultType.done && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open PDF ($label): ${result.message}'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('PDF OPEN ERROR: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Unable to open $fileName. Please ensure the file exists in assets/pdf/'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _launchUrl(BuildContext context, String urlString) async {
    final uri = Uri.tryParse(urlString);
    if (uri == null || !uri.hasScheme) return;
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening $urlString...'), behavior: SnackBarBehavior.floating),
        );
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<String> objectives = [
      'Introduce participants to foundational concepts in AI, Machine Learning, and Deep Learning.',
      'Demonstrate practical applications of AI and ML techniques across domains.',
      'Explore precision agriculture methods powered by AI and ML.',
      'Build research competency by analyzing recent studies in precision agriculture.',
      'Provide hands-on training using modern AI and ML software tools.',
    ];

    final List<String> programContents = [
      'Fundamentals of Precision Agriculture',
      'Role of AI, Machine Learning, and IoT in modern farming',
      'Smart agriculture architectures, applications, and deployment challenges',
      'Soft computing approaches for agricultural data',
      'Computer vision algorithms tailored for precision agriculture',
      'Practical demonstrations and hands-on workshops with AI/ML tools',
    ];

    final List<String> patrons = [
      'Dr. C G Betsurmath, Executive Secretary, JSSMVP, Mysuru',
      'Prof. M H Dhananjaya, Advisor (T), JSSMVP, Mysuru',
      'Dr. B Suresh, Pro Chancellor, JSSAHER, Mysuru & Director, JSSMVP, Mysuru',
      'Dr. H R Mahadevaswamy, Joint Director (TED), JSSMVP, Mysuru',
    ];

    final List<String> resourcePersons = [
      'Dr. M. S. Sheshshayee, Professor & Head Department of Physiology UAS, GKVK, Bengaluru.',
      'Dr. Milli Pant, Professor, Department of Applied Mathematics and Scientific Computing, IIT- Roorkee.',
      'Dr. S.N. Omkar, Chief Research Scientist, Control & Guidance, Aerospace Engineering, IISc, Bengaluru.',
      'Dr. D.S. Guru, Professor and Chairman, Department of Studies in Computer Science, University of Mysore, Mysuru.',
      'Dr. K Rajan, Principal Scientist, ICAR – IISWC, RC-Datia, Madhya Pradesh.',
      'Dr. SiddeswaraMayura Guru, Director, Data Science at Terrestrial Ecosystem Research Network, University of Melbourne, Australia',
      'Dr. Manjunath S, Leading Engineer, Samsung Electro mechanics India Pvt. Ltd, Bengaluru',
      'Dr. ShivaramaVaramballi, Professor of Psychiatry, NIMHANS, Bengaluru',
      'Dr. Prabhudev Jagadeesh, Professor, JSS Academy of Technical Education, Bengaluru',
      'Mr. Pradeep H K, Assistant Professor, JSS Academy of Technical Education, Bengaluru',
      'Mr. Abhilash Manu, Innovation Leader, Ernst and Young, Bengaluru, India',
    ];

    final List<String> modeOfFdpItems = [
      '10-10-2022 To 15-10-2022 ONLINE (7:00 PM To 9:30 PM)',
      '17-10-2022 To 21-10-2022 OFFLINE (9:30 AM To 5:15 PM)',
      'It is mandatory to attend both online and offline sessions of FDP',
    ];

    final List<String> coordinatorDetails = [
      'Dr. Prabhudev Jagadeesh, Professor, Department of CSE\nMobile no : 9886893897',
      'Co-Coordinator:\nMr. Pradeep H.K, Asst. Professor, Department of CSE\nMobile No. 9738456263',
    ];

    final List<String> organisingCommittee = [
      'Dr. Naveen N C, Professor & Head,',
      'All Teaching and Non-Teaching Staff\nDepartment of Computer Science and Engineering\nJSS Academy of Technical Education',
    ];

    final accordionSections = [
    {
    'title': 'RESOURCE PERSONS',
    'content': Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: resourcePersons.map((person) => _buildBulletItem(person)).toList(),
    ),
    },
    {
    'title': 'TARGET PARTICIPANTS',
    'content': const Text(
    'As per the directives of the AICTE Training and Learning (ATAL) Academy, the target audience includes faculty members of AICTE approved institutions, Research scholars, PG Scholars.',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    textAlign: TextAlign.justify,
    ),
    },
    {
    'title': 'REGISTRATION',
    'content': Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Text(
    'No Registration Fee.',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: JSSColors.primaryMaroon,
    height: 1.5,
    ),
    ),
    const SizedBox(height: 8),
    RichText(
    text: TextSpan(
    style: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    children: [
    const TextSpan(
    text:
    'It is mandatory to submit the registration form in the enclosed format signed by the Head of Department/Institution and email to ',
    ),
    TextSpan(
    text: 'jssatebatalfdp@gmail.com',
    style: const TextStyle(
    color: JSSColors.primaryMaroon,
    fontWeight: FontWeight.bold,
    decoration: TextDecoration.underline,
    ),
    recognizer: TapGestureRecognizer()
    ..onTap = () => _launchUrl(context, 'mailto:jssatebatalfdp@gmail.com'),
    ),
    ],
    ),
    ),
    const SizedBox(height: 10),
    const Text(
    'Participants can register for this FDP on AICTE-ATAL website by following the steps below:',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: JSSColors.textDark,
    height: 1.5,
    ),
    ),
    const SizedBox(height: 8),
    Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Text(
    '1. ',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: JSSColors.primaryMaroon,
    height: 1.5,
    ),
    ),
    Expanded(
    child: RichText(
    text: TextSpan(
    style: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.5,
    ),
    children: [
    const TextSpan(text: 'Sign-up at '),
    TextSpan(
    text: 'https://atalacademy.aicte-india.org/signup',
    style: const TextStyle(
    color: JSSColors.primaryMaroon,
    fontWeight: FontWeight.bold,
    decoration: TextDecoration.underline,
    ),
    recognizer: TapGestureRecognizer()
    ..onTap = () => _launchUrl(
    context,
    'https://atalacademy.aicte-india.org/signup',
    ),
    ),
    const TextSpan(
    text: ' (If the participant doesn\'t have an account as participant)',
    ),
    ],
    ),
    ),
    ),
    ],
    ),
    ),
    _buildNumberedItem(2, 'Register as Participant'),
    _buildNumberedItem(
    3,
    'Click on FDPs/CPDPs/Workshop Select Type as \'ATAL\', Select Month as \'October\', Select Thrust area as \'Thrust areas\'',
    ),
    _buildNumberedItem(
    4,
    'Register for the Title “Artificial Intelligence and Machine learning Techniques for Precision Agriculture.”',
    ),
    ],
    ),
    },
    {
    'title': 'TEST & CERTIFICATE',
    'content': RichText(
    textAlign: TextAlign.justify,
    text: TextSpan(
    style: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    children: [
    const TextSpan(
    text:
    'For details regarding Test, Attendance and Certificate please refer the ATAL scheme document ',
    ),
    TextSpan(
    text: 'https://atalacademy.aicte-india.org/assets/data/scheme_doc.pdf',
    style: const TextStyle(
    color: JSSColors.primaryMaroon,
    fontWeight: FontWeight.bold,
    decoration: TextDecoration.underline,
    ),
    recognizer: TapGestureRecognizer()
    ..onTap = () => _launchUrl(
    context,
    'https://atalacademy.aicte-india.org/assets/data/scheme_doc.pdf',
    ),
    ),
    ],
    ),
    ),
    },
    {
    'title': 'MODE OF FDP',
    'content': Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: modeOfFdpItems.map((item) => _buildBulletItem(item)).toList(),
    ),
    },
    {
    'title': 'ABOUT CSE DEPARTMENT',
    'content': const Text(
    'The Department of Computer Science and Engineering was established in the year 1997, with the objective of imparting quality Education in the field of Computer Science and Engineering. The department is accredited by NBA with current intake of 180 Students. The department has to its credit a team of qualified, experienced and dedicated faculty, whose main aim is to equip students with the knowledge and expertise to grow professionally and contribute significantly to the society. The department is recognized as a research centre by Visvesvaraya Technological University, Belagavi. Faculty members are actively involved in publishing research papers in various International Journals and Conferences. Department regularly organizes Student development programmes, faculty development programmes, conferences and workshops. A continuous interaction with industries is established through MOUs, Industry visits and Internships. With rapidly evolving technology and continuous need for innovation, it has been the Department\'s ongoing endeavor to produce quality engineering Graduates.',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    textAlign: TextAlign.justify,
    ),
    },
    {
    'title': 'ABOUT ATAL',
    'content': const Text(
    'AICTE Training And Learning (ATAL) Academy is committed for development of quality technical education in the country by initiating various schemes launched by Ministry of Human Resource Development, Govt. of India. Its vision is to empower faculty to achieve goals of Higher Education such as access, equity and quality. Main objective of ATAL Academies is to plan and help in imparting quality technical education in the country and to support Technical Institutions in fostering Research, Innovation and Entrepreneurship through training in various emerging areas.',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    textAlign: TextAlign.justify,
    ),
    },
    {
    'title': 'CO-ORDINATOR DETAILS',
    'content': Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: coordinatorDetails.map((item) => _buildBulletItem(item)).toList(),
    ),
    },
    {
    'title': 'ORGANISING COMMITTEE',
    'content': Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: organisingCommittee.map((item) => _buildBulletItem(item)).toList(),
    ),
    },
    ];

    return Scaffold(
    appBar: AppBar(
    backgroundColor: JSSColors.surfaceWhite,
    elevation: 1,
    foregroundColor: JSSColors.primaryMaroon,
    title: const Text(
    'ATAL FDP CSE',
    style: TextStyle(
    fontWeight: FontWeight.bold,
    color: JSSColors.primaryMaroon,
    fontSize: 16,
    ),
    ),
    ),
    body: JSSGeometricBackground(
    child: ListView(
    padding: EdgeInsets.zero,
    children: [
    // 1. Header Image with Overlay Title
    SizedBox(
    height: 240,
    width: double.infinity,
    child: Stack(
    fit: StackFit.expand,
    children: [
    Image.asset(
    'assets/images/atal_fdp_header.jpg',
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
    return Container(
    color: JSSColors.primaryMaroon,
    alignment: Alignment.center,
    child: const Icon(
    Icons.cast_for_education_rounded,
    color: JSSColors.goldenAccent,
    size: 48,
    ),
    );
    },
    ),
    Container(
    decoration: BoxDecoration(
    gradient: LinearGradient(
    colors: [
    Colors.black.withValues(alpha: 0.85),
    Colors.black.withValues(alpha: 0.40),
    Colors.black.withValues(alpha: 0.70),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    ),
    ),
    ),
    Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
    color: JSSColors.goldenAccent,
    borderRadius: BorderRadius.circular(4),
    ),
    child: const Text(
    'Sponsored by ATAL Academy',
    style: TextStyle(
    color: JSSColors.primaryMaroon,
    fontSize: 11,
    fontWeight: FontWeight.bold,
    ),
    ),
    ),
    const SizedBox(height: 12),
    const Text(
    'Faculty Development Programme Sponsored by ATAL Academy',
    style: TextStyle(
    color: Colors.white70,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
    ),
    ),
    const SizedBox(height: 6),
    const Text(
    'Artificial Intelligence and Machine learning Techniques for Precision Agriculture\n(10-10-2022 to 22-10-2022)',
    style: TextStyle(
    color: Colors.white,
    fontSize: 16.5,
    fontWeight: FontWeight.bold,
    height: 1.3,
    shadows: [
    Shadow(
    offset: Offset(0, 1),
    blurRadius: 4,
    color: Colors.black,
    ),
    ],
    ),
    ),
    ],
    ),
    ),
    ],
    ),
    ),

    // 2. Moving Sentence Marquee Ticker with Inline Tappable Links
    _FdpMarqueeBanner(
    onBrochureTap: () => _openPdfAsset(context, 'FDP Brochure', 'FDP_brochure.pdf'),
    onRegistrationTap: () => _launchUrl(context, 'https://atalacademy.aicte.gov.in/signup'),
    ),

    // 3. Detailed FDP Content Sections
    Padding(
    padding: const EdgeInsets.all(18),
    child: Column(
    children: [
    const SizedBox(height: 4),

    // Card 1: Programme Title, Logos, About the FDP & Objectives
    _buildContentCard(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Center(
    child: Text(
    'FACULTY DEVELOPMENT PROGRAMME',
    style: TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w900,
    color: JSSColors.primaryMaroon,
    height: 1.35,
    letterSpacing: 0.3,
    ),
    textAlign: TextAlign.center,
    ),
    ),
    const SizedBox(height: 16),

    // AICTE & ATAL Logos Row
    Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
    _buildLogoBadge('assets/images/aicte_logo.jpg', 'AICTE'),
    _buildLogoBadge('assets/images/atal_logo.png', 'ATAL'),
    ],
    ),
    const SizedBox(height: 16),
    Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
    const SizedBox(height: 14),

    // About the FDP
    const Text(
    'About the FDP',
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: JSSColors.primaryMaroon,
    ),
    ),
    const SizedBox(height: 10),
    const Text(
    'Agriculture forms the backbone of national food security, employment, and economic stability. With global food demand projected to rise significantly by 2050, adopting sustainable, technology-driven farming is essential to boost yield and resource efficiency.\n\n'
    'Precision agriculture combines spatial and temporal data with intelligent analytics to optimize crop management, productivity, and sustainability. Technologies such as Artificial Intelligence (AI), Machine Learning (ML), Deep Learning, Data Mining, and IoT enable automated monitoring and resilient decision-making across modern farms.\n\n'
    'This Faculty Development Programme introduces participants to current advancements, practical applications, benefits, and challenges of state-of-the-art AI and ML techniques in precision agriculture.',
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: JSSColors.textDark,
    height: 1.6,
    ),
    textAlign: TextAlign.justify,
    ),
    const SizedBox(height: 20),
    Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
    const SizedBox(height: 14),

    // Objectives with ATAL Badge
    Row(
    children: [
    Container(
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(8),
    border: Border.all(
    color: JSSColors.primaryMaroon.withValues(alpha: 0.35),
    ),
    ),
    child: Image.asset(
    'assets/images/atal_logo.png',
    height: 42,
    width: 42,
    fit: BoxFit.contain,
    errorBuilder: (context, error, stackTrace) => const Icon(
    Icons.school_rounded,
    color: JSSColors.primaryMaroon,
    size: 32,
    ),
    ),
    ),
    const SizedBox(width: 12),
    const Expanded(
    child: Text(
    'OBJECTIVES',
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w900,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.3,
    ),
    ),
    ),
    ],
    ),
    const SizedBox(height: 14),
    ...List.generate(
    objectives.length,
    (index) => _buildNumberedItem(index + 1, objectives[index]),
    ),
    ],
    ),
    ),

    const SizedBox(height: 18),

    // Card 2: Program Contents
    _buildContentCard(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    _buildSectionHeader(Icons.list_alt_rounded, 'Program Contents'),
    const SizedBox(height: 14),
    Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
    color: JSSColors.primaryMaroon.withValues(alpha: 0.04),
    borderRadius: BorderRadius.circular(12),
    border: Border(
    left: BorderSide(
    color: JSSColors.primaryMaroon,
    width: 4,
    ),
    ),
    ),
    child: Column(
    children: programContents
        .map((topic) => _buildBulletItem(topic))
        .toList(),
    ),
    ),
    ],
    ),
    ),

    const SizedBox(height: 18),

    // Card 3: Chief Patron & Patrons / Co-Patron
    _buildContentCard(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    _buildSectionHeader(Icons.verified_user_rounded, 'CHIEF PATRON'),
    const SizedBox(height: 12),
    Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
    color: JSSColors.primaryMaroon.withValues(alpha: 0.04),
    borderRadius: BorderRadius.circular(12),
    border: Border(
    left: BorderSide(
    color: JSSColors.primaryMaroon,
    width: 4,
    ),
    ),
    ),
    child: _buildBulletItem(
    'His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji\nPresident, JSS Mahavidyapeetha, Mysuru',
    ),
    ),
    const SizedBox(height: 20),
    Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
    const SizedBox(height: 14),
    _buildSectionHeader(Icons.groups_rounded, 'PATRONS / CO-PATRON'),
    const SizedBox(height: 12),
    Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
    color: JSSColors.primaryMaroon.withValues(alpha: 0.04),
    borderRadius: BorderRadius.circular(12),
    border: Border(
    left: BorderSide(
    color: JSSColors.primaryMaroon,
    width: 4,
    ),
    ),
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Text(
    'PATRONS',
    style: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w800,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.4,
    ),
    ),
    const SizedBox(height: 8),
    ...patrons.map((patron) => _buildBulletItem(patron)),
    const SizedBox(height: 10),
    const Text(
    'CO-PATRON',
    style: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w800,
    color: JSSColors.primaryMaroon,
    letterSpacing: 0.4,
    ),
    ),
    const SizedBox(height: 8),
    _buildBulletItem(
    'Dr. Bhimasen Soragaon, Principal, JSSATE, Bengaluru',
    ),
    ],
    ),
    ),
    ],
    ),
    ),

    const SizedBox(height: 22),

    // 4. Expandable Accordion List
    ...accordionSections.map(
    (section) => _FdpExpandableTile(
    title: section['title'] as String,
    child: section['content'] as Widget,
    ),
    ),

    const SizedBox(height: 24),
    ],
    ),
    ),
    ],
    ),
    ),
    );
  }

  Widget _buildContentCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLogoBadge(String assetPath, String fallbackLabel) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(
        assetPath,
        height: 76,
        width: 76,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => SizedBox(
          height: 76,
          width: 76,
          child: Center(
            child: Text(
              fallbackLabel,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(
              color: JSSColors.goldenAccent.withValues(alpha: 0.4),
            ),
          ),
          child: Icon(
            icon,
            color: JSSColors.primaryMaroon,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberedItem(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number. ',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
              height: 1.5,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: JSSColors.textDark,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 7, right: 10),
            child: Icon(
              Icons.circle,
              size: 6,
              color: JSSColors.primaryMaroon,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: JSSColors.textDark,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FdpExpandableTile extends StatefulWidget {
  final String title;
  final Widget child;

  const _FdpExpandableTile({
    required this.title,
    required this.child,
  });

  @override
  State<_FdpExpandableTile> createState() => _FdpExpandableTileState();
}

class _FdpExpandableTileState extends State<_FdpExpandableTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.65),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                decoration: const BoxDecoration(
                  color: JSSColors.primaryMaroon,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                    Icon(
                      _isExpanded ? Icons.remove_rounded : Icons.add_rounded,
                      color: JSSColors.goldenAccent,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: widget.child,
              ),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 220),
            ),
          ],
        ),
      ),
    );
  }
}

class _FdpMarqueeBanner extends StatefulWidget {
  final VoidCallback onBrochureTap;
  final VoidCallback onRegistrationTap;

  const _FdpMarqueeBanner({
    required this.onBrochureTap,
    required this.onRegistrationTap,
  });

  @override
  State<_FdpMarqueeBanner> createState() => _FdpMarqueeBannerState();
}

class _FdpMarqueeBannerState extends State<_FdpMarqueeBanner> {
  late final ScrollController _scrollController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScrolling();
    });
  }

  void _startScrolling() {
    _timer = Timer.periodic(const Duration(milliseconds: 35), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.offset;
        if (currentScroll >= maxScroll) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.jumpTo(currentScroll + 1.2);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildTickerItem() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Welcome to JSSATE, Bengaluru  ✦  FDP Details ',
          style: TextStyle(
            color: JSSColors.goldenAccent,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        InkWell(
          onTap: widget.onBrochureTap,
          borderRadius: BorderRadius.circular(4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5), width: 0.8),
            ),
            child: const Text(
              '(Click Here : Brochure)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: widget.onRegistrationTap,
          borderRadius: BorderRadius.circular(4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              color: JSSColors.goldenAccent.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: JSSColors.goldenAccent, width: 0.8),
            ),
            child: const Text(
              '(Click Here : Registration)',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
        ),
        const Text(
          '   ✦   ',
          style: TextStyle(
            color: JSSColors.goldenAccent,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon,
        border: const Border(
          top: BorderSide(color: JSSColors.goldenAccent, width: 1.5),
          bottom: BorderSide(color: JSSColors.goldenAccent, width: 1.5),
        ),
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildTickerItem(),
              _buildTickerItem(),
              _buildTickerItem(),
              _buildTickerItem(),
            ],
          ),
        ),
      ),
    );
  }
}