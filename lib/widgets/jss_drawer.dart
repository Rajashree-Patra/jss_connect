import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import 'jss_logo_emblem.dart';
import 'jss_social_media_section.dart';
import 'jss_footer.dart';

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
            _buildDrawerItem(context, Icons.campaign_outlined, Icons.campaign, 'Updates & Circulars', 2),
            _buildDrawerItem(context, Icons.info_outline, Icons.info, 'About & Contact', 3),
            _buildDrawerItem(context, Icons.link_outlined, Icons.link, 'External Links', 4),
            _buildDrawerItem(context, Icons.widgets_outlined, Icons.widgets, 'More', 5),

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
