import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'ariia_screen.dart';
import 'rti_screen.dart';
import 'grievance_support_screen.dart';
import 'alumni_screen.dart';
import 'media_coverage_screen.dart';
import 'career_opportunity_screen.dart';
import 'atal_fdp_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Future<void> _launchExternalUrl(BuildContext context, String urlString) async {
    final uri = Uri.tryParse(urlString);
    if (uri == null || !uri.hasScheme) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('URL LAUNCH ERROR: $e');
    }
  }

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

  void _onSectionTap(BuildContext context, String title) {
    if (title == 'AICTE SPICES') {
      _openPdfAsset(context, 'AICTE SPICES Sanction Letter', 'Sanctioned-Letter-from-AICTE.pdf');
      return;
    }
    if (title == 'ATAL FDP CSE') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AtalFdpScreen()),
      );
      return;
    }
    if (title == 'JSSATEB-BLOG') {
      _launchExternalUrl(context, 'https://jssatebengaluru.blogspot.com/');
      return;
    }
    if (title == 'ARIIA') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AriiaScreen()),
      );
      return;
    }
    if (title == 'Alumni') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AlumniScreen()),
      );
      return;
    }
    if (title == 'Right-to-Information-RTI') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RtiScreen()),
      );
      return;
    }
    if (title == 'Grievance Support') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const GrievanceSupportScreen()),
      );
      return;
    }
    if (title == 'Media Coverage') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MediaCoverageScreen()),
      );
      return;
    }
    if (title == 'Career Opportunity') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CareerOpportunityScreen()),
      );
      return;
    }
    if (title == 'Virtual Campus Tour') {
      _launchExternalUrl(context, 'https://youtu.be/MRw-MADIXe0?si=o88Cxzu5x4RSUynP');
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title section selected'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = [
      const _MoreItem(
        title: 'AICTE SPICES',
        subtitle: 'Scheme for Promoting Interests, Creativity and Ethics',
        icon: Icons.stars_rounded,
      ),
      const _MoreItem(
        title: 'ATAL FDP CSE',
        subtitle: 'Faculty Development Programs & Workshops',
        icon: Icons.cast_for_education_rounded,
      ),
      const _MoreItem(
        title: 'JSSATEB-BLOG',
        subtitle: 'Campus Articles, Student Writings & Blogs',
        icon: Icons.newspaper_rounded,
      ),
      const _MoreItem(
        title: 'ARIIA',
        subtitle: 'Atal Ranking of Institutions on Innovation Achievements',
        icon: Icons.emoji_events_rounded,
      ),
      const _MoreItem(
        title: 'Alumni',
        subtitle: 'Alumni Network, Association & Engagements',
        icon: Icons.groups_rounded,
      ),
      const _MoreItem(
        title: 'Right-to-Information-RTI',
        subtitle: 'Statutory Information & Public Disclosures',
        icon: Icons.gavel_rounded,
      ),
      const _MoreItem(
        title: 'Grievance Support',
        subtitle: 'Student & Staff Grievance Redressal Cell',
        icon: Icons.report_problem_rounded,
      ),
      const _MoreItem(
        title: 'Media Coverage',
        subtitle: 'Press Releases, News & Media Mentions',
        icon: Icons.campaign_rounded,
      ),
      const _MoreItem(
        title: 'Parents Grievance',
        subtitle: 'Parent Feedback & Support Portal',
        icon: Icons.family_restroom_rounded,
      ),
      const _MoreItem(
        title: 'Career Opportunity',
        subtitle: 'Faculty & Staff Openings at JSSATEB',
        icon: Icons.work_rounded,
      ),
      const _MoreItem(
        title: 'Virtual Campus Tour',
        subtitle: '360° Interactive Campus View & Infrastructure',
        icon: Icons.tour_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Campus Services & Portals',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Campus Services & Portals',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Explore academic initiatives, alumni, grievances, career opportunities, and campus media.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            ...sections.map((item) => _buildSectionCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, _MoreItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onSectionTap(context, item.title),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                  ),
                  child: Icon(
                    item.icon,
                    color: JSSColors.primaryMaroon,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: JSSColors.primaryMaroon,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        style: const TextStyle(
                          color: JSSColors.textMuted,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: JSSColors.goldenAccent,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MoreItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const _MoreItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
