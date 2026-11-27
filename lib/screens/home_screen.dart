import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_section_header.dart';
import '../widgets/jss_hero_section.dart';
import '../widgets/jss_geometric_background.dart';
import '../widgets/jss_recruiter_marquee.dart';
import '../widgets/jss_editorial_badges_row.dart';
import '../models/announcement_model.dart';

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
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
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
                          () => onNavigateTab(2),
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
                          Icons.business_center_outlined,
                          'Placements',
                          'Recruiters & Stats',
                          () => onNavigateTab(3),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildEditorialLink(
                          context,
                          Icons.info_outline,
                          'About & Campus',
                          'Vision, Mission & Map',
                          () => onNavigateTab(3),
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
                        JSSSectionHeader(
                          title: 'Circulars & Announcements',
                          actionText: 'View All',
                          onActionPressed: () => onNavigateTab(2),
                        ),
                        const SizedBox(height: 12),
                        ...announcements.map((item) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  Divider(color: JSSColors.primaryMaroon.withValues(alpha: 0.2)),
                                ],
                              ),
                            )),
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

  Widget _buildEditorialLink(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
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
            Text(
              title,
              style: JSSTypography.cardTitle,
            ),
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
}
