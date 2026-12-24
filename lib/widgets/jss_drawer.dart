import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import 'jss_logo_emblem.dart';
import 'jss_social_media_section.dart';
import 'jss_footer.dart';
import '../screens/academics_screen.dart';
import '../screens/facilities_page.dart';
import '../screens/student_support_page.dart';
import '../screens/research_page.dart';
import '../screens/naac_page.dart';
import '../screens/placements_page.dart';
import '../screens/external_links_screen.dart';
import '../screens/more_screen.dart';

class JSSDrawer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelectTab;

  const JSSDrawer({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: JSSColors.primaryMaroon,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          children: [
            // Drawer Header
            Row(
              children: [
                const JSSLogoEmblem(size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'JSS CONNECT',
                        style: TextStyle(
                          color: JSSColors.goldenAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        'JSSATE Bengaluru',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.menu_open_rounded, color: JSSColors.goldenAccent, size: 24),
                  tooltip: 'Close Menu',
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 6),

            // Navigation Items (Home, Admissions, Academics, Facilities, etc. in logical order)
            _buildDrawerItem(context, Icons.home_outlined, Icons.home, 'Home', 0),
            _buildDrawerItem(context, Icons.assignment_outlined, Icons.assignment, 'Admissions', 1),
            _buildAcademicsDrawerItem(context),
            _buildFacilitiesDrawerItem(context),
            _buildStudentSupportDrawerItem(context),
            _buildResearchDrawerItem(context),
            _buildNaacDrawerItem(context),
            _buildPlacementsDrawerItem(context),
            _buildDrawerItem(context, Icons.campaign_outlined, Icons.campaign, 'Updates', 2),
            _buildDrawerItem(context, Icons.business_outlined, Icons.business, 'About Us', 3),
            _buildExternalLinksDrawerItem(context),
            _buildMoreDrawerItem(context),

            const SizedBox(height: 16),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 12),

            // Social Media Section inside Drawer
            const JSSSocialMediaSection(),

            const SizedBox(height: 16),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 12),

            // Footer inside Drawer
            const JSSFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    IconData outlinedIcon,
    IconData filledIcon,
    String title,
    int tabIndex,
  ) {
    final isSelected = selectedIndex == tabIndex;
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: isSelected ? JSSColors.goldenAccent.withValues(alpha: 0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: Icon(
          isSelected ? filledIcon : outlinedIcon,
          color: isSelected ? JSSColors.goldenAccent : Colors.white70,
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? JSSColors.goldenAccent : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          onSelectTab(tabIndex);
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget _buildAcademicsDrawerItem(BuildContext context) {
    final isSelected = selectedIndex == 2;
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: isSelected ? JSSColors.goldenAccent.withValues(alpha: 0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: Icon(
          isSelected ? Icons.school : Icons.school_outlined,
          color: isSelected ? JSSColors.goldenAccent : Colors.white70,
          size: 20,
        ),
        title: Text(
          'Academics & Departments',
          style: TextStyle(
            color: isSelected ? JSSColors.goldenAccent : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AcademicsScreen(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFacilitiesDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.apartment_outlined,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'Facilities & Infrastructure',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FacilitiesPage(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStudentSupportDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.support_agent_outlined,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'Student Support',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudentSupportPage(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResearchDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.biotech_outlined,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'Research & Development',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ResearchPage(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNaacDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.verified_outlined,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'NAAC Accreditation',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NaacPage(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlacementsDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.business_center_outlined,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'Placements & Training',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PlacementsPage(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExternalLinksDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.link_rounded,
          color: Colors.white70,
          size: 20,
        ),
        title: const Text(
          'External Portals & Links',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ExternalLinksScreen(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMoreDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        leading: const Icon(
          Icons.grid_view_rounded,
          color: JSSColors.goldenAccent,
          size: 20,
        ),
        title: const Text(
          'More Menu / All Portals',
          style: TextStyle(
            color: JSSColors.goldenAccent,
            fontWeight: FontWeight.bold,
            fontSize: 13.5,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MoreScreen(),
            ),
          );
        },
      ),
    );
  }
}
