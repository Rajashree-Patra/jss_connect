import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'grievance_general_screen.dart';
import 'grievance_scst_screen.dart';
import 'grievance_eoc_screen.dart';

class GrievanceSupportScreen extends StatelessWidget {
  const GrievanceSupportScreen({super.key});

  Future<void> _launchUrl(BuildContext context, String urlString) async {
    final uri = Uri.tryParse(urlString);
    if (uri == null || !uri.hasScheme) return;
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening $urlString...'), behavior: SnackBarBehavior.floating),
        );
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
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

  void _onOptionTap(BuildContext context, String title) {
    if (title == 'General') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const GrievanceGeneralScreen()),
      );
      return;
    }
    if (title == 'SC/ST/OBC') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const GrievanceScstScreen()),
      );
      return;
    }
    if (title == 'Equal Opportunity Cell') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const GrievanceEocScreen()),
      );
      return;
    }
    if (title == 'JSSATEB-CICC Link') {
      _launchUrl(context, 'https://docs.google.com/forms/d/e/1FAIpQLSeIVv2-KlN6M5do3SbdK3vKzER70Wj7Ayu96SANDI-tLYJfkA/viewform');
      return;
    }
    if (title == 'Sexual Harassment at Workplace-Act') {
      _openPdfAsset(context, 'Sexual Harassment at Workplace Act', 'Sexual-Harassment-at-Workplace-Act.pdf');
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title grievance option selected'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final options = [
      const _GrievanceOption(
        title: 'General',
        subtitle: 'General Student & Staff Grievance Redressal',
        icon: Icons.support_agent_rounded,
      ),
      const _GrievanceOption(
        title: 'SC/ST/OBC',
        subtitle: 'SC/ST/OBC Standing Committee & Support Cell',
        icon: Icons.groups_rounded,
      ),
      const _GrievanceOption(
        title: 'Equal Opportunity Cell',
        subtitle: 'Equal Opportunity & Equity Promotion Cell',
        icon: Icons.balance_rounded,
      ),
      const _GrievanceOption(
        title: 'JSSATEB-CICC Link',
        subtitle: 'College Internal Complaints Committee',
        icon: Icons.link_rounded,
      ),
      const _GrievanceOption(
        title: 'Sexual Harassment at Workplace-Act',
        subtitle: 'POSH Act & Internal Complaints Guidance',
        icon: Icons.security_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Grievance Support',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Grievance Redressal Committees',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a specific cell or committee below to access support details and portals.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            ...options.map((item) => _buildOptionCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, _GrievanceOption item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onOptionTap(context, item.title),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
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
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                      const SizedBox(height: 3),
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

class _GrievanceOption {
  final String title;
  final String subtitle;
  final IconData icon;

  const _GrievanceOption({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
