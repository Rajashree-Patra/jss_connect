import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'calendar_of_events_screen.dart';
import 'professional_bodies_screen.dart';
import 'jss_collaborations_screen.dart';
import 'civil_engineering_department_screen.dart';
import 'physics_department_screen.dart';
import 'mathematics_department_screen.dart';
import 'computer_science_department_screen.dart';
import 'artificial_intelligence_department_screen.dart';
import 'electronics_communication_department_screen.dart';
import 'electronics_instrumentation_department_screen.dart';
import 'chemistry_department_screen.dart';
import 'humanities_department_screen.dart';
import 'information_science_department_screen.dart';
import 'mechanical_engineering_department_screen.dart';
import 'robotics_automation_department_screen.dart';
import 'bca_department_screen.dart';
import 'mca_department_screen.dart';
import 'mba_department_screen.dart';
import 'mtech_data_science_department_screen.dart';

class AcademicsScreen extends StatefulWidget {
  const AcademicsScreen({super.key});

  @override
  State<AcademicsScreen> createState() => _AcademicsScreenState();
}

class _AcademicsScreenState extends State<AcademicsScreen> {
  bool _isDepartmentsExpanded = false;

  final List<Map<String, dynamic>> _departments = const [
    {'name': 'Civil Engineering', 'icon': Icons.engineering_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Computer Science & Engineering', 'icon': Icons.computer_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Computer Science & Engineering (AI & ML)', 'icon': Icons.psychology_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Electronics and Communication Engineering', 'icon': Icons.settings_input_antenna_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Electronics and Instrumentation Engineering', 'icon': Icons.memory_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Information Science and Engineering', 'icon': Icons.dns_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Mechanical Engineering', 'icon': Icons.precision_manufacturing_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Robotics and Automation', 'icon': Icons.smart_toy_rounded, 'type': 'Undergraduate B.E.'},
    {'name': 'Bachelor of Computer Applications (BCA)', 'icon': Icons.laptop_chromebook_rounded, 'type': 'Undergraduate BCA'},
    {'name': 'M.Tech in DS', 'icon': Icons.data_object_rounded, 'type': 'Postgraduate M.Tech'},
    {'name': 'Master of Computer Applications (MCA)', 'icon': Icons.terminal_rounded, 'type': 'Postgraduate MCA'},
    {'name': 'Master of Business and Administration (MBA)', 'icon': Icons.trending_up_rounded, 'type': 'Postgraduate MBA'},
    {'name': 'Physics Department', 'icon': Icons.science_rounded, 'type': 'Basic Sciences'},
    {'name': 'Chemistry Department', 'icon': Icons.biotech_rounded, 'type': 'Basic Sciences'},
    {'name': 'Mathematics Department', 'icon': Icons.calculate_rounded, 'type': 'Basic Sciences'},
    {'name': 'Department Of Humanities', 'icon': Icons.menu_book_rounded, 'type': 'Basic Sciences'},
  ];

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Academics & Departments',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Explore academic departments, VTU calendar of events, professional student chapters, and industry MOUs.',
            style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),

          // Departments Dropdown Card
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  setState(() {
                    _isDepartmentsExpanded = !_isDepartmentsExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                            ),
                            child: const Icon(Icons.apartment_rounded, color: JSSColors.primaryMaroon, size: 26),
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
                                    'Departments',
                                    style: TextStyle(
                                      color: JSSColors.primaryMaroon,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'Departments & Programs',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: JSSColors.primaryMaroon,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Undergraduate, Postgraduate & Science Departments',
                                  style: TextStyle(
                                    color: JSSColors.textDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isDepartmentsExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                              color: JSSColors.primaryMaroon,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      if (_isDepartmentsExpanded) ...[
                        const SizedBox(height: 14),
                        const Divider(color: JSSColors.goldenAccent, height: 1),
                        const SizedBox(height: 10),
                        ..._departments.map((dept) => Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: Material(
                                color: const Color(0xFFFAF8F3),
                                borderRadius: BorderRadius.circular(10),
                                child: InkWell(
                                  onTap: () {
                                    if (dept['name'] == 'Civil Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const CivilEngineeringDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Physics Department') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const PhysicsDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Mathematics Department') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MathematicsDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Chemistry Department') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ChemistryDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Department Of Humanities') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const HumanitiesDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Computer Science & Engineering (AI & ML)') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ArtificialIntelligenceDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Electronics and Communication Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ElectronicsCommunicationDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Electronics and Instrumentation Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ElectronicsInstrumentationDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Information Science and Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const InformationScienceDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Mechanical Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MechanicalEngineeringDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Robotics and Automation' || dept['name'] == 'Robotics & Automation') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const RoboticsAutomationDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Bachelor of Computer Applications (BCA)' || dept['name'] == 'Bachelor of Computer Applications' || dept['name'] == 'BCA') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const BcaDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Master of Computer Applications (MCA)' || dept['name'] == 'Master of Computer Applications' || dept['name'] == 'MCA') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const McaDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'M.Tech in DS' || dept['name'] == 'M.Tech in Data Science') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MtechDataScienceDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Master of Business and Administration (MBA)' || dept['name'] == 'Master of Business and Administration' || dept['name'] == 'MBA') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MbaDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Computer Science & Engineering' || dept['name'] == 'Computer Science and Engineering') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ComputerScienceDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'Master of Computer Applications (MCA)' || dept['name'] == 'Master of Computer Applications' || dept['name'] == 'MCA') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const McaDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'M.Tech in DS' || dept['name'] == 'Data Science') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const InformationScienceDepartmentScreen(),
                                        ),
                                      );
                                    } else if (dept['name'] == 'VLSI Design' || dept['name'] == 'Department of VLSI Design') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const ElectronicsCommunicationDepartmentScreen(),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${dept['name']} selected'),
                                          behavior: SnackBarBehavior.floating,
                                          duration: const Duration(seconds: 1),
                                        ),
                                      );
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(dept['icon'] as IconData, color: JSSColors.primaryMaroon, size: 20),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                dept['name'] as String,
                                                style: const TextStyle(
                                                  color: JSSColors.primaryMaroon,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 13,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                dept['type'] as String,
                                                style: const TextStyle(
                                                  color: JSSColors.textMuted,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 14),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Calendar of Events Card
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CalendarOfEventsScreen(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                        ),
                        child: const Icon(Icons.calendar_month_rounded, color: JSSColors.primaryMaroon, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Calendar of Events',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Calendar of Events',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'VTU Academic Calendars (VI Sem, II & IV Sem, M.Tech-DS)',
                              style: TextStyle(
                                color: JSSColors.textDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Professional Bodies Card
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfessionalBodiesScreen(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                        ),
                        child: const Icon(Icons.group_rounded, color: JSSColors.primaryMaroon, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Professional Bodies',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Professional Bodies',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'IEEE Student Branch, CSI, ISTE & Student Chapters',
                              style: TextStyle(
                                color: JSSColors.textDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // JSS Collaborations Card
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const JssCollaborationsScreen(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                        ),
                        child: const Icon(Icons.handshake_rounded, color: JSSColors.primaryMaroon, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'JSS Collaborations',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'JSS Collaborations and MOU\'S',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'Industry linkages, academic MOUs, and research partnerships',
                              style: TextStyle(
                                color: JSSColors.textDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
