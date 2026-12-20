import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class ErpCategory {
  final String title;
  final List<String> items;

  const ErpCategory({
    required this.title,
    required this.items,
  });
}

class CollegeAutomationScreen extends StatelessWidget {
  const CollegeAutomationScreen({super.key});

  final List<ErpCategory> _categories = const [
    ErpCategory(
      title: 'Academics',
      items: [
        'Time-table',
        'Attendance',
        'Calendar Of Events',
        'Lesson Plan',
        'Internal Assessment',
        'University Exam Results & Analysis',
        'Project',
        'Co-curricular Activities',
        'Feedback',
        'Placement',
        'Faculty Information System',
        'Student Information System',
      ],
    ),
    ErpCategory(
      title: 'Accreditation',
      items: [
        'Outcome Based Education(NBA)',
      ],
    ),
    ErpCategory(
      title: 'Administration',
      items: [
        'Admission',
        'On-line Admission',
        'Fee Collection & Tracking',
        'Financial Management',
        'Revenue',
        'Offline Tally Integration',
        'Leave Management System',
        'Faculty Appraisal Management System',
        'Hostel Management System',
        'Open Notice Board - Department, College levels',
      ],
    ),
    ErpCategory(
      title: 'Platform Specific Features',
      items: [
        'Hosted on private cloud',
        'Very high levels of security',
        'Mobile Apps on Android & iOS',
        'SMS, Email Integrations',
        'Data Analytics',
        'Separate logins / for all roles with drill-down dashboards',
        'Very high & accurate customization based on specific needs of the institution.',
        'Content Updates(Syllabus, Guidelines) to minimize data entry',
        'Data services to ease data migration',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'College Automation System',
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
                  'COLLEGE AUTOMATION SYSTEMS',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.deepMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 14),

              // Overview Description Paragraph
              const Text(
                'The ERP solution is available at JSS Academy of Technical Education for all the Departments, Establishment & Accounts section, Training & Placement unit and Hostels. The main focus of this solution is to have “Easy Access to Information”, Quantification of OBE implementations at the Institute level, Department level and finally at the individual course level. The outcome of this solution is used to orient all academic activities to attain “Excellence” over the time.',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: JSSColors.textDark,
                  height: 1.55,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 18),

              // Sub-heading
              const Text(
                'Following facilities are currently available at JSSATEB - ERP',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: JSSColors.deepMaroon,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 14),

              // Responsive Table/Grid View of Categories
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 600) {
                    // 2-Column Table layout for wide screens
                    return Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildTableCard(_categories[0])),
                            const SizedBox(width: 14),
                            Expanded(child: _buildTableCard(_categories[1])),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildTableCard(_categories[2])),
                            const SizedBox(width: 14),
                            Expanded(child: _buildTableCard(_categories[3])),
                          ],
                        ),
                      ],
                    );
                  } else {
                    // Stacked Table Card layout for mobile screens
                    return Column(
                      children: _categories
                          .map((cat) => Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: _buildTableCard(cat),
                              ))
                          .toList(),
                    );
                  }
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableCard(ErpCategory category) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: const Color(0xFFC0B8B0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Bar with Centered Title
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: JSSColors.deepMaroon,
            child: Text(
              category.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Content Box
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: category.items.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '•  ',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontSize: 13,
                            color: JSSColors.textDark,
                            height: 1.4,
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
