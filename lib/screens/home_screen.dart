import 'package:flutter/material.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_section_header.dart';
import '../widgets/jss_hero_section.dart';
import '../widgets/jss_geometric_background.dart';
import '../widgets/jss_recruiter_marquee.dart';
import '../widgets/jss_editorial_badges_row.dart';
import '../models/announcement_model.dart';
import 'facilities_page.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final announcements = [
      const Announcement(
        title: 'VTU Odd Semester Examination Guidelines 2026',
        description: 'Detailed circular regarding CIE marks submission, hall ticket download, and exam hall regulations.',
        date: '20 May 2026',
        category: 'Circular',
      ),
      const Announcement(
        title: 'Campus Recruitment Drive - TCS Ninja & Digital',
        description: 'Eligible 2025 batch engineering students are required to register on the placement portal by 28th May.',
        date: '18 May 2026',
        category: 'Placements',
      ),
      const Announcement(
        title: 'National Conference on Emerging Trends in AI & IoT',
        description: 'Department of ECE is hosting the annual national conference. Call for papers is now open.',
        date: '14 May 2026',
        category: 'Academics',
      ),
    ];

    final recruiters = [
      'Accenture',
      'Adobe',
      'Amazon',
      'Atos',
      'Betsol',
      'Bosch',
      'Cognizant',
      'HSBC',
      'Huawei',
      'IBM',
      'Infosys',
      'KPMG',
      'L&T',
      'McAfee',
      'Microsoft',
      'Schneider',
      'TCS',
      'Wipro',
    ];

    return JSSGeometricBackground(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Immersive Hero Section
            JSSHeroSection(
              onExplorePressed: () => onNavigateTab(1), // Admissions tab
              onNavigateTab: onNavigateTab,
            ),

            const SizedBox(height: 28),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Accreditations & Recognitions Collage Container (AICTE, NAAC, NIRF, SJY, The Week)
                  const JSSEditorialBadgesCollage(),

                  const SizedBox(height: 16),

                  // 3. Institutional Introduction (Crisp White Card with Dark High-Contrast Text)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'JSS Academy of Technical Education, Bengaluru',
                          style: JSSTypography.displayTitle,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Established in 1997 under JSS Mahavidyapeetha, Mysore, JSSATEB is dedicated to nurturing world-class engineers and innovators. Set across a sprawling 21-acre green campus in Bengaluru, the institution combines rigorous academics, state-of-the-art research laboratories, and unparalleled industry placement opportunities.',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: JSSColors.textDark,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 3.5. CAMPUS LIFE & INFRASTRUCTURE Section (Mockup Match)
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 2.5,
                        color: JSSColors.primaryMaroon,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'CAMPUS LIFE & INFRASTRUCTURE',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w900,
                          color: JSSColors.primaryMaroon,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                      ),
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
                        // Header row: Maroon-tinted circle icon, bold title, subtitle, right arrow
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const FacilitiesPage(),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFFCDAC9),
                                ),
                                child: const Icon(
                                  Icons.apartment,
                                  color: JSSColors.primaryMaroon,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 14),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Explore Campus Facilities',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        color: JSSColors.primaryMaroon,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      '21.17-acre campus • 300 Mbps Wi-Fi • 3 Academic Blocks',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: JSSColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.chevron_right,
                                color: JSSColors.primaryMaroon,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        // 6 Pill Chips in Wrap layout
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            _buildFacilityChip(
                              context,
                              Icons.menu_book_outlined,
                              'Library',
                            ),
                            _buildFacilityChip(
                              context,
                              Icons.home_outlined,
                              'Hostel',
                            ),
                            _buildFacilityChip(
                              context,
                              Icons.directions_bus_outlined,
                              'Transport',
                            ),
                            _buildFacilityChip(
                              context,
                              Icons.science_outlined,
                              'Labs',
                            ),
                            _buildFacilityChip(
                              context,
                              Icons.sports_soccer_outlined,
                              'Sports',
                            ),
                            _buildFacilityChip(
                              context,
                              Icons.local_cafe_outlined,
                              'Cafeteria',
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // Full-width Gold CTA Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const FacilitiesPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: JSSColors.goldenAccent,
                              foregroundColor: JSSColors.primaryMaroon,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'View All Campus Facilities',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: JSSColors.primaryMaroon,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(
                                  Icons.arrow_forward,
                                  size: 18,
                                  color: JSSColors.primaryMaroon,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 4. Quick Access Editorial Links
                  const JSSSectionHeader(title: 'Quick Portals'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildEditorialLink(
                          context,
                          Icons.assignment_outlined,
                          'Admissions 2026-27',
                          'UG, PG & Ph.D',
                          () => onNavigateTab(1),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildEditorialLink(
                          context,
                          Icons.campaign_outlined,
                          'Circulars & Notices',
                          'VTU & Examination',
                          () => onNavigateTab(3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildEditorialLink(
                          context,
                          Icons.school_outlined,
                          'Academics',
                          'Departments & Calendar',
                          () => onNavigateTab(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildEditorialLink(
                          context,
                          Icons.info_outline,
                          'About Us',
                          'Vision, Mission & Map',
                          () => onNavigateTab(4),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 36),

                  // 5. Latest Announcements (Crisp White Card)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                      ),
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
                        JSSSectionHeader(
                          title: 'Circulars & Announcements',
                          actionText: 'View All',
                          onActionPressed: () => onNavigateTab(3),
                        ),
                        const SizedBox(height: 12),
                        ...announcements.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: JSSTypography.cardTitle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      item.date,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF8A650D),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.description,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: JSSColors.textDark,
                                    height: 1.45,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Divider(
                                  color: JSSColors.primaryMaroon.withValues(
                                    alpha: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // 6. Top Recruiters Auto-Scrolling Marquee / Roller
                  const JSSSectionHeader(title: 'Top Recruiters'),
                  const SizedBox(height: 12),
                  JSSRecruiterMarquee(recruiters: recruiters),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditorialLink(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: JSSColors.goldenAccent.withValues(alpha: 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.explore, color: JSSColors.primaryMaroon, size: 26),
            const SizedBox(height: 10),
            Text(title, style: JSSTypography.cardTitle),
            const SizedBox(height: 2),
            const Text(
              'View Details',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFacilityChip(BuildContext context, IconData icon, String label) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FacilitiesPage(initialCategory: label),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.8),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: JSSColors.primaryMaroon),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
