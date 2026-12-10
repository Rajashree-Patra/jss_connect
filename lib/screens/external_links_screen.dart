import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class ExternalLinksScreen extends StatelessWidget {
  const ExternalLinksScreen({super.key});

  Future<void> _launchExternalUrl(BuildContext context, String urlString) async {
    final uri = Uri.tryParse(urlString);
    if (uri == null || !uri.hasScheme) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid link URL'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open $urlString'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open $urlString'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final jssLinks = [
      const _LinkItem(
        title: 'Suttur Kshetra',
        category: 'JSS Trust',
        url: 'https://jssonline.org/sri-suttur-math/',
        icon: Icons.account_balance_rounded,
      ),
      const _LinkItem(
        title: 'JSSMVP',
        category: 'JSS Mahavidyapeetha',
        url: 'https://jssonline.org/',
        icon: Icons.school_rounded,
      ),
      const _LinkItem(
        title: 'STEP',
        category: 'JSSATEB Tech Park',
        url: 'https://www.jssatebstep.com/',
        icon: Icons.lightbulb_rounded,
      ),
      const _LinkItem(
        title: 'IC-AISMART 2027',
        category: 'International Conference',
        url: 'https://www.ic-aismart.com/',
        icon: Icons.event_note_rounded,
      ),
      const _LinkItem(
        title: 'JSSAJDTC',
        category: 'Advanced Training Centre',
        url: 'https://jssajdtc.org/',
        icon: Icons.psychology_rounded,
      ),
    ];

    final regulatoryLinks = [
      const _LinkItem(
        title: 'Visvesvaraya Technological University - VTU',
        category: 'Affiliated University',
        url: 'https://vtu.ac.in/',
        icon: Icons.verified_user_rounded,
      ),
      const _LinkItem(
        title: 'National Assessment & Accreditation Council',
        category: 'NAAC Accreditation',
        url: 'https://naac.gov.in/index.php/en/',
        icon: Icons.star_rounded,
      ),
      const _LinkItem(
        title: 'All India Council for Technical Education - AICTE',
        category: 'Regulatory Body',
        url: 'https://aicte.gov.in/',
        icon: Icons.policy_rounded,
      ),
      const _LinkItem(
        title: 'AICTE Scholarship',
        category: 'Student Schemes',
        url: 'https://www.aicte.gov.in/schemes/students-development-schemes',
        icon: Icons.card_membership_rounded,
      ),
      const _LinkItem(
        title: 'Government of Karnataka',
        category: 'State Portal',
        url: 'http://www.karnataka.gov.in/',
        icon: Icons.gavel_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'External Portals & Links',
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
              'External Portals & Links',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Official web portals, university affiliations, regulatory bodies, and scholarship portals.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),

            // 1. JSS Mahavidyapeetha & Campus Portals Header
            _buildCategoryHeader('JSS Mahavidyapeetha & Campus Portals'),
            const SizedBox(height: 12),
            ...jssLinks.map((item) => _buildLinkCard(context, item)),

            const SizedBox(height: 24),

            // 2. University, Accreditations & Govt Portals Header
            _buildCategoryHeader('Affiliations, Accreditations & Government'),
            const SizedBox(height: 12),
            ...regulatoryLinks.map((item) => _buildLinkCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHeader(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: JSSColors.goldenAccent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLinkCard(BuildContext context, _LinkItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _launchExternalUrl(context, item.url),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                  ),
                  child: Icon(
                    item.icon,
                    color: JSSColors.primaryMaroon,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item.title,
                        style: JSSTypography.cardTitle,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.open_in_new_rounded,
                  color: JSSColors.goldenAccent,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkItem {
  final String title;
  final String category;
  final String url;
  final IconData icon;

  const _LinkItem({
    required this.title,
    required this.category,
    required this.url,
    required this.icon,
  });
}
