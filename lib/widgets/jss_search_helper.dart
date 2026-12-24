import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import 'jss_contact_modal.dart';
import '../screens/civil_engineering_department_screen.dart';
import '../screens/computer_science_department_screen.dart';
import '../screens/artificial_intelligence_department_screen.dart';
import '../screens/electronics_communication_department_screen.dart';
import '../screens/electronics_instrumentation_department_screen.dart';
import '../screens/information_science_department_screen.dart';
import '../screens/mechanical_engineering_department_screen.dart';
import '../screens/robotics_automation_department_screen.dart';
import '../screens/bca_department_screen.dart';
import '../screens/mtech_data_science_department_screen.dart';
import '../screens/mca_department_screen.dart';
import '../screens/mba_department_screen.dart';
import '../screens/physics_department_screen.dart';
import '../screens/chemistry_department_screen.dart';
import '../screens/mathematics_department_screen.dart';
import '../screens/humanities_department_screen.dart';
import '../screens/calendar_of_events_screen.dart';
import '../screens/professional_bodies_screen.dart';
import '../screens/jss_collaborations_screen.dart';
import '../screens/dean_research_screen.dart';
import '../screens/student_support_page.dart';

class SearchItem {
  final String title;
  final String category;
  final IconData icon;
  final VoidCallback onTap;

  SearchItem({
    required this.title,
    required this.category,
    required this.icon,
    required this.onTap,
  });
}

void showJssSearchDialog(BuildContext context, Function(int) onNavigateTab) {
  showDialog(
    context: context,
    builder: (context) => _SearchDialogContent(onNavigateTab: onNavigateTab),
  );
}

class _SearchDialogContent extends StatefulWidget {
  final Function(int) onNavigateTab;

  const _SearchDialogContent({required this.onNavigateTab});

  @override
  State<_SearchDialogContent> createState() => _SearchDialogContentState();
}

class _SearchDialogContentState extends State<_SearchDialogContent> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  List<SearchItem> _getAllItems(BuildContext context) {
    return [
      SearchItem(
        title: 'Home / Dashboard',
        category: 'Main',
        icon: Icons.home_rounded,
        onTap: () {
          Navigator.pop(context);
          widget.onNavigateTab(0);
        },
      ),
      SearchItem(
        title: 'Admissions Portal, Courses & Fees',
        category: 'Admissions',
        icon: Icons.school_rounded,
        onTap: () {
          Navigator.pop(context);
          widget.onNavigateTab(1);
        },
      ),
      SearchItem(
        title: 'Academics & Departments',
        category: 'Academics',
        icon: Icons.school_outlined,
        onTap: () {
          Navigator.pop(context);
          widget.onNavigateTab(2);
        },
      ),
      SearchItem(
        title: 'Circulars & Updates / VTU Events',
        category: 'Updates',
        icon: Icons.notifications_active_rounded,
        onTap: () {
          Navigator.pop(context);
          widget.onNavigateTab(3);
        },
      ),
      SearchItem(
        title: 'About & Contact / Location Map',
        category: 'Support',
        icon: Icons.contact_support_rounded,
        onTap: () {
          Navigator.pop(context);
          widget.onNavigateTab(4);
          showJssContactModal(context);
        },
      ),
      SearchItem(
        title: 'Civil Engineering',
        category: 'Engineering Dept',
        icon: Icons.engineering_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CivilEngineeringDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Computer Science & Engineering',
        category: 'Engineering Dept',
        icon: Icons.computer_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ComputerScienceDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Computer Science & Engineering (AI & ML)',
        category: 'Engineering Dept',
        icon: Icons.psychology_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ArtificialIntelligenceDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Electronics and Communication Engineering',
        category: 'Engineering Dept',
        icon: Icons.settings_input_antenna_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ElectronicsCommunicationDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Electronics and Instrumentation Engineering',
        category: 'Engineering Dept',
        icon: Icons.memory_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ElectronicsInstrumentationDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Information Science and Engineering',
        category: 'Engineering Dept',
        icon: Icons.dns_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const InformationScienceDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Mechanical Engineering',
        category: 'Engineering Dept',
        icon: Icons.precision_manufacturing_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const MechanicalEngineeringDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Robotics and Automation',
        category: 'Engineering Dept',
        icon: Icons.smart_toy_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const RoboticsAutomationDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Bachelor of Computer Applications (BCA)',
        category: 'Postgraduate / UG',
        icon: Icons.laptop_chromebook_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const BcaDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Master of Technology in Data Science',
        category: 'Postgraduate M.Tech',
        icon: Icons.data_object_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const MtechDataScienceDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Master of Computer Applications (MCA)',
        category: 'Postgraduate MCA',
        icon: Icons.terminal_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const McaDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Master of Business Administration (MBA)',
        category: 'Postgraduate MBA',
        icon: Icons.trending_up_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const MbaDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Physics Department',
        category: 'Basic Sciences',
        icon: Icons.science_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PhysicsDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Chemistry Department',
        category: 'Basic Sciences',
        icon: Icons.biotech_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ChemistryDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Mathematics Department',
        category: 'Basic Sciences',
        icon: Icons.calculate_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const MathematicsDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Department Of Humanities',
        category: 'Basic Sciences',
        icon: Icons.menu_book_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const HumanitiesDepartmentScreen()));
        },
      ),
      SearchItem(
        title: 'Calendar of Events & VTU Calendars',
        category: 'Academics',
        icon: Icons.calendar_month_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CalendarOfEventsScreen()));
        },
      ),
      SearchItem(
        title: 'Professional Bodies (IEEE, CSI, ISTE)',
        category: 'Student Chapters',
        icon: Icons.group_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfessionalBodiesScreen()));
        },
      ),
      SearchItem(
        title: 'JSS Collaborations and MOUs',
        category: 'Industry',
        icon: Icons.handshake_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const JssCollaborationsScreen()));
        },
      ),
      SearchItem(
        title: 'Student Support & Welfare',
        category: 'Support',
        icon: Icons.support_agent_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentSupportPage()));
        },
      ),
      SearchItem(
        title: 'Dean Research & Research Portal',
        category: 'Research',
        icon: Icons.biotech_rounded,
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => const DeanResearchScreen()));
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final allItems = _getAllItems(context);
    final filteredItems = _query.isEmpty
        ? allItems
        : allItems.where((item) =>
            item.title.toLowerCase().contains(_query) ||
            item.category.toLowerCase().contains(_query)).toList();

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: JSSColors.goldenAccent, width: 1.5),
      ),
      title: const Text(
        'Search JSS Connect Pages',
        style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 16),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.85,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.65,
            minHeight: 300,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: JSSColors.textDark, fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'Type department, exam, admission, research...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                  filled: true,
                  fillColor: const Color(0xFFFAF8F3),
                  prefixIcon: const Icon(Icons.search_rounded, color: JSSColors.primaryMaroon, size: 20),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                ),
                onChanged: (val) {
                  setState(() {
                    _query = val.toLowerCase().trim();
                  });
                },
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filteredItems.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching pages found',
                          style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: filteredItems.length,
                        itemBuilder: (context, index) {
                          final item = filteredItems[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAF8F3),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                            ),
                            child: ListTile(
                              dense: true,
                              leading: Icon(item.icon, color: JSSColors.primaryMaroon, size: 20),
                              title: Text(
                                item.title,
                                style: const TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.5,
                                ),
                              ),
                              subtitle: Text(
                                item.category,
                                style: const TextStyle(color: JSSColors.textMuted, fontSize: 10.5),
                              ),
                              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: JSSColors.goldenAccent),
                              onTap: item.onTap,
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close', style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
}

void handleSearchQuery(BuildContext context, String query, Function(int) onNavigateTab) {
  showJssSearchDialog(context, onNavigateTab);
}
