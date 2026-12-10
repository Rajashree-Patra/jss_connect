import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import 'jss_logo_emblem.dart';
import 'jss_social_media_section.dart';
import 'jss_footer.dart';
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
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          children: [
            // Drawer Header
            Row(
              children: [
                const JSSLogoEmblem(size: 44),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'JSS CONNECT',
                        style: TextStyle(
                          color: JSSColors.goldenAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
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
              ],
            ),
            const SizedBox(height: 20),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 10),

            // Navigation Items
            _buildDrawerItem(context, Icons.home_outlined, Icons.home, 'Home', 0),
            _buildDrawerItem(context, Icons.assignment_outlined, Icons.assignment, 'Admissions', 1),
            _buildFacilitiesDrawerItem(context),
            _buildStudentSupportDrawerItem(context),
            _buildResearchDrawerItem(context),
            _buildNaacDrawerItem(context),
            _buildPlacementsDrawerItem(context),
            _buildDrawerItem(context, Icons.campaign_outlined, Icons.campaign, 'Updates & Circulars', 2),
            _buildDrawerItem(context, Icons.info_outline, Icons.info, 'About & Contact', 3),
            _buildExternalLinksDrawerItem(context),
            _buildMoreDrawerItem(context),

            const SizedBox(height: 24),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 16),

            // Social Media Section inside Drawer
            const JSSSocialMediaSection(),

            const SizedBox(height: 24),
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
            const SizedBox(height: 16),

            // Footer inside Drawer
            const JSSFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildFacilitiesDrawerItem(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.apartment_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'Facilities',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.support_agent_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'Student Support',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.biotech_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'Research',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.verified_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'NAAC',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.work_outline,
          color: Colors.white70,
        ),
        title: const Text(
          'Training & Placements',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.link_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'External Links',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.widgets_outlined,
          color: Colors.white70,
        ),
        title: const Text(
          'More',
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
            fontSize: 14,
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

  Widget _buildDrawerItem(BuildContext context, IconData icon, IconData selectedIcon, String label, int index) {
    final isSelected = selectedIndex == index;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? JSSColors.goldenAccent.withValues(alpha: 0.25) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          isSelected ? selectedIcon : icon,
          color: isSelected ? JSSColors.goldenAccent : Colors.white70,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          onSelectTab(index);
        },
      ),
    );
  }
}
