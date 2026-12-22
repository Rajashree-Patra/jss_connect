import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class GovernanceOption {
  final String title;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const GovernanceOption({
    required this.title,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.account_tree_rounded,
  });
}

class GovernanceScreen extends StatelessWidget {
  const GovernanceScreen({super.key});

  static const List<GovernanceOption> _options = [
    GovernanceOption(
      title: 'Organogram of the Institution',
      subtitle: 'Institutional Leadership & Hierarchy Structure',
      pdfUrl: 'assets/pdf/Organizational-chart.pdf',
      icon: Icons.account_tree_rounded,
    ),
    GovernanceOption(
      title: 'Service Rules',
      subtitle: 'Staff Conduct, Cadre Rules & Employment Conditions',
      pdfUrl: 'assets/pdf/JSS-Service-Rules.pdf',
      icon: Icons.gavel_rounded,
    ),
    GovernanceOption(
      title: 'JSSATEB-Committees-Statutory',
      subtitle: 'Statutory Governing Council & Institutional Committees',
      pdfUrl: 'assets/pdf/JSSATEB_ Website_Committees_Statuatory 26-27_28.09.2026.pdf',
      icon: Icons.verified_user_rounded,
    ),
    GovernanceOption(
      title: 'JSSATEB-Committees-Administration',
      subtitle: 'Administrative Committees & Executive Bodies',
      pdfUrl: 'assets/pdf/JSSATEB_ Website_Committees_Admin_ 26-27_ 28-09-2026.pdf',
      icon: Icons.admin_panel_settings_rounded,
    ),
    GovernanceOption(
      title: 'CICC Committee Members',
      subtitle: 'College Internal Complaints Committee Members',
      pdfUrl: 'assets/pdf/JSS_Circular_CICC 2025-26 23-Oct-2025 (1) (1).pdf',
      icon: Icons.groups_rounded,
    ),
  ];

  void _openPdf(BuildContext context, GovernanceOption option) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: option.title,
          pdfUrl: option.pdfUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Governance',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Title
                const Center(
                  child: Text(
                    'INSTITUTIONAL GOVERNANCE',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Governing Council, Organogram, Service Rules & Statutory Committees',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),

                // 5 Option Cards
                ..._options.map((option) => _buildMaroonOptionCard(context, option)),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMaroonOptionCard(BuildContext context, GovernanceOption option) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openPdf(context, option),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.8),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(option.icon, color: JSSColors.goldenAccent, size: 24),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        option.subtitle,
                        style: const TextStyle(
                          color: JSSColors.goldenAccent,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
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
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
