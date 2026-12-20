import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class AboutJssatebScreen extends StatelessWidget {
  const AboutJssatebScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'About JSSATEB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Title
              const Center(
                child: Text(
                  'ABOUT JSSATEB',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 14),

              // Paragraph 1: History & Establishment Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Text(
                  'JSS Academy of Technical Education (JSSATE) was established in the year 1997 at Bengaluru and is under the umbrella of JSS Mahavidyapeetha, Mysuru. JSSATE is the result of the vision of our President, His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji to proactively participate in establishing a world class Institution for Technical Education. The Campus is located on a sprawling 21.17 acres land surrounded by lush green plantation on the South-Western edge of Bengaluru City. The institution is affiliated to Visvesvaraya Technological University (VTU), Belagavi, India.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: JSSColors.textDark,
                    height: 1.55,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Section: Vision Title
              const Text(
                'Vision',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),

              // Vision Banner (Maroon background instead of grey, with quote badge)
              _buildMaroonQuoteCard(
                bullets: [
                  'To be among the finest Institutions providing Engineering and Management Education empowered with research, innovation and entrepreneurship.',
                ],
              ),
              const SizedBox(height: 24),

              // Section: Mission Title
              const Text(
                'Mission',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),

              // Mission Banner (Maroon background instead of grey, with quote badge)
              _buildMaroonQuoteCard(
                bullets: [
                  'Strive towards Excellence in teaching–learning process and nurture personality development.',
                  'Encourage Research, Innovation & Entrepreneurship.',
                  'Train to uphold highest ethical standards in all activities.',
                ],
              ),
              const SizedBox(height: 24),

              // Programs, Research & Infrastructure Combined Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'At present JSSATE, Bengaluru has eight under graduate and two post graduate programs in Engineering along with post graduate programs in Business Administration (MBA) and Computer Applications (MCA). All the departments have been recognized as “research Centres” from VTU, Belagavi. More than 120 candidates are pursuing research programs at JSSATE, Bengaluru. The total strength of students is more than 3000.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: JSSColors.textDark,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'JSSATE, Bengaluru has an excellent infrastructure with the state-of-the art equipment and machinery as laboratory facilities. The Institution has spacious classrooms and the laboratories. The whole building is networked and has centralized browsing facility with 700 Mbps dedicated internet facility. The entire college has Wi-Fi facility. The Institute has qualified faculty having specializations in differnet domains of Science,Engineering,Technology and Management. The Institute has a centralized library with open access facility for students. The Institute Digital library has online access to International journals. Book bank facility is available for EWS students.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: JSSColors.textDark,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // NAAC A+ Accreditation Highlight Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: JSSColors.goldenAccent,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.stars_rounded,
                        color: JSSColors.primaryMaroon,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Institute has been accredited with an A+ grade by the National Assessment and Accreditation Council (NAAC), New Delhi in 2022.',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w900,
                          color: JSSColors.primaryMaroon,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 3 Expandable NBA Accreditation Subsections with Program Lists
              const ExpandableNbaSection(
                title:
                    'THE FOLLOWING UG PROGRAMS ARE ACCREDITED BY NATIONAL BOARD OF ACCREDITATION (NBA) FOR THREE YEARS FROM 2023 TO 2026.',
                programs: [
                  'Computer Science & Engineering',
                  'Electronics & Communication Engineering',
                ],
              ),
              const SizedBox(height: 12),

              const ExpandableNbaSection(
                title:
                    'THE FOLLOWING UG PROGRAMS ARE ACCREDITED BY NATIONAL BOARD OF ACCREDITATION (NBA) FOR THREE YEARS FROM 2020 TO 2023.',
                programs: [
                  'Civil Engineering',
                  'Computer Science & Engineering',
                  'Information Science & Engineering',
                  'Electronics & Communication Engineering',
                  'Mechanical Engineering',
                ],
              ),
              const SizedBox(height: 12),

              const ExpandableNbaSection(
                title:
                    'THE FOLLOWING UG PROGRAMS ARE ACCREDITED BY NATIONAL BOARD OF ACCREDITATION (NBA) FOR THREE YEARS FROM 2017 TO 2020.',
                programs: [
                  'Electronics & Instrumentation Engineering',
                  'Industrial Engineering and Management',
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget to build Vision and Mission cards with Maroon background and quote icon
  Widget _buildMaroonQuoteCard({required List<String> bullets}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: JSSColors.goldenAccent,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quote Icon in white circle with maroon quote symbol
          Container(
            width: 38,
            height: 38,
            margin: const EdgeInsets.only(top: 2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.format_quote_rounded,
                color: JSSColors.primaryMaroon,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Bullet Points Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: bullets.map((bullet) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(
                          color: JSSColors.goldenAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          bullet,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom Expandable Maroon Section for NBA Accreditations
class ExpandableNbaSection extends StatefulWidget {
  final String title;
  final List<String> programs;

  const ExpandableNbaSection({
    super.key,
    required this.title,
    required this.programs,
  });

  @override
  State<ExpandableNbaSection> createState() => _ExpandableNbaSectionState();
}

class _ExpandableNbaSectionState extends State<ExpandableNbaSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.8),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header Bar (Clickable)
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        height: 1.35,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      _isExpanded ? Icons.remove_rounded : Icons.add_rounded,
                      color: JSSColors.goldenAccent,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable Content Body
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.98),
                border: Border(
                  top: BorderSide(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.programs.map((program) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.verified_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            program,
                            style: const TextStyle(
                              color: JSSColors.textDark,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}
