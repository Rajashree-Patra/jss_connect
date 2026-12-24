import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'about_jssmvp_screen.dart';
import 'about_jssateb_screen.dart';
import 'vision_mission_screen.dart';
import 'gallery_screen.dart';
import 'messages_screen.dart';
import 'employee_benefits_screen.dart';
import 'college_automation_screen.dart';
import 'administration_screen.dart';
import 'vtu_affiliation_screen.dart';
import 'audit_reports_screen.dart';
import 'aicte_eoa_screen.dart';
import 'reports_downloads_screen.dart';
import 'green_initiatives_screen.dart';
import 'accreditation_ranking_screen.dart';
import 'cicc_details_screen.dart';
import 'governance_screen.dart';
import 'nirf_screen.dart';
import 'naac_page.dart';

class AboutUsOption {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool hasDropdown;
  final List<String>? subOptions;

  const AboutUsOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.hasDropdown = false,
    this.subOptions,
  });
}

class AboutUsScreen extends StatelessWidget {
  final ScrollController? scrollController;

  const AboutUsScreen({super.key, this.scrollController});

  Future<void> _launchMoodleUrl(BuildContext context) async {
    final uri = Uri.parse('http://103.174.70.234/moodle/');
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open Moodle portal'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _launchIrinsUrl(BuildContext context) async {
    final uri = Uri.parse('https://jssateb.irins.org/');
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open IRINS portal'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final options = const [
      AboutUsOption(
        title: 'About JSSMVP',
        subtitle: 'JSS Mahavidyapeetha Trust & History',
        icon: Icons.account_balance_rounded,
      ),
      AboutUsOption(
        title: 'About JSSATEB',
        subtitle: 'Campus History, Growth & Legacy since 1997',
        icon: Icons.school_rounded,
      ),
      AboutUsOption(
        title: 'Vision and Mission, Quality Policy',
        subtitle: 'Core Values, Educational Objectives & Policy',
        icon: Icons.flag_rounded,
      ),
      AboutUsOption(
        title: 'Gallery',
        subtitle: 'Campus Photos, Events, Infrastructure & Highlights',
        icon: Icons.photo_library_rounded,
      ),
      AboutUsOption(
        title: 'Messages',
        subtitle: 'Messages from His Holiness & Institutional Leaders',
        icon: Icons.forum_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'Governance',
        subtitle: 'Governing Council & Decision-Making Bodies',
        icon: Icons.account_tree_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'Administration',
        subtitle: 'Leadership, Principal & Administrative Office',
        icon: Icons.admin_panel_settings_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'CICC DETAILS',
        subtitle: 'College Internal Complaints Committee Details',
        icon: Icons.groups_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'AICTE EOA',
        subtitle: 'Extension of Approval Letters & Approvals',
        icon: Icons.approval_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'AUDIT REPORTS',
        subtitle: 'Financial, Academic & Institutional Audit Reports',
        icon: Icons.assessment_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'VTU University Affiliation',
        subtitle: 'VTU Affiliation Letters & Statutory Orders',
        icon: Icons.workspace_premium_rounded,
        hasDropdown: true,
      ),
      AboutUsOption(
        title: 'Accreditation and Ranking',
        subtitle: 'NAAC A+, NBA Accredited Branches & NIRF',
        icon: Icons.stars_rounded,
      ),
      AboutUsOption(
        title: 'Moodle',
        subtitle: 'Learning Management System & E-Resources',
        icon: Icons.computer_rounded,
      ),
      AboutUsOption(
        title: 'JSSATEB Green Initiatives',
        subtitle: 'Sustainability, Eco-Campus & Solar Power',
        icon: Icons.eco_rounded,
      ),
      AboutUsOption(
        title: 'College Automation System',
        subtitle: 'Student ERP, Attendance & Academic Portal',
        icon: Icons.smart_toy_rounded,
      ),
      AboutUsOption(
        title: 'Employee Benefits',
        subtitle: 'Faculty Welfare, Provident Fund & Benefits',
        icon: Icons.badge_rounded,
      ),
      AboutUsOption(
        title: 'Reports and Downloads',
        subtitle: 'Annual Reports, Handbooks & Document Downloads',
        icon: Icons.folder_zip_rounded,
      ),
      AboutUsOption(
        title: 'NIRF',
        subtitle: 'National Institutional Ranking Framework Submissions & Data',
        icon: Icons.assessment_rounded,
      ),
      AboutUsOption(
        title: 'NAAC',
        subtitle: 'NAAC A+ Accreditation, SSR Reports & IQAC Quality Cell',
        icon: Icons.stars_rounded,
      ),
      AboutUsOption(
        title: 'IRINS',
        subtitle: 'Indian Research Information Network System & Faculty Profiles',
        icon: Icons.biotech_rounded,
      ),
    ];

    return JSSGeometricBackground(
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'About Us',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Select an option below to explore institutional details, governance, and administration.',
            style: TextStyle(
              color: JSSColors.textMuted,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),

          ...options.map((option) => _buildOptionCard(context, option)),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, AboutUsOption option) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (option.title == 'About JSSMVP') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutJssmvpScreen(),
                ),
              );
            } else if (option.title == 'About JSSATEB') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutJssatebScreen(),
                ),
              );
            } else if (option.title == 'Vision and Mission, Quality Policy') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VisionMissionScreen(),
                ),
              );
            } else if (option.title == 'Gallery') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GalleryScreen(),
                ),
              );
            } else if (option.title == 'Messages') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MessagesScreen(),
                ),
              );
            } else if (option.title == 'Employee Benefits') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmployeeBenefitsScreen(),
                ),
              );
            } else if (option.title == 'College Automation System') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CollegeAutomationScreen(),
                ),
              );
            } else if (option.title == 'VTU University Affiliation') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VtuAffiliationScreen(),
                ),
              );
            } else if (option.title == 'AICTE EOA') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AicteEoaScreen(),
                ),
              );
            } else if (option.title == 'AUDIT REPORTS') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AuditReportsScreen(),
                ),
              );
            } else if (option.title == 'Reports and Downloads') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ReportsDownloadsScreen(),
                ),
              );
            } else if (option.title == 'JSSATEB Green Initiatives') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GreenInitiativesScreen(),
                ),
              );
            } else if (option.title == 'Administration') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AdministrationScreen(),
                ),
              );
            } else if (option.title == 'Accreditation and Ranking') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AccreditationRankingScreen(),
                ),
              );
            } else if (option.title == 'CICC DETAILS') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CiccDetailsScreen(),
                ),
              );
            } else if (option.title == 'Governance') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GovernanceScreen(),
                ),
              );
            } else if (option.title == 'NIRF') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NirfScreen(),
                ),
              );
            } else if (option.title == 'NAAC') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NaacPage(),
                ),
              );
            } else if (option.title == 'IRINS') {
              _launchIrinsUrl(context);
            } else if (option.title == 'Moodle') {
              _launchMoodleUrl(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${option.title} selected'),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 1),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.5),
              ),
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
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Icon(
                    option.icon,
                    color: JSSColors.primaryMaroon,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: JSSColors.primaryMaroon,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        option.subtitle,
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
                Icon(
                  option.hasDropdown
                      ? Icons.arrow_drop_down_rounded
                      : Icons.arrow_forward_ios_rounded,
                  color: JSSColors.goldenAccent,
                  size: option.hasDropdown ? 26 : 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
