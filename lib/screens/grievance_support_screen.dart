import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GrievanceSupportScreen extends StatelessWidget {
  const GrievanceSupportScreen({super.key});

  void _onOptionTap(BuildContext context, String title) {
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
