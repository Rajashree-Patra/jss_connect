import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class CiccOption {
  final String title;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const CiccOption({
    required this.title,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.gavel_rounded,
  });
}

class CiccDetailsScreen extends StatelessWidget {
  const CiccDetailsScreen({super.key});

  static const List<CiccOption> _options = [
    CiccOption(
      title: 'CICC COMMITTEE',
      subtitle: 'Internal Complaints Committee Members & Office Orders',
      pdfUrl: 'assets/pdf/JSS_Circular_CICC 2025-26 23-Oct-2025 (1).pdf',
      icon: Icons.groups_rounded,
    ),
    CiccOption(
      title: 'Annual Report 2024-25',
      subtitle: 'CICC Institutional Annual Performance Report 2024-25',
      pdfUrl: 'assets/pdf/CICC-2024-25-Annual-Report.pdf',
      icon: Icons.assessment_rounded,
    ),
    CiccOption(
      title: 'Annual Report 2023-24',
      subtitle: 'CICC Institutional Annual Performance Report 2023-24',
      pdfUrl: 'assets/pdf/Annual Report CICC 2023-24-Signed.pdf',
      icon: Icons.assessment_rounded,
    ),
    CiccOption(
      title: 'Annual Report 2022-23',
      subtitle: 'CICC Institutional Annual Performance Report 2022-23',
      pdfUrl: 'assets/pdf/Annua_Report_2022_23.pdf',
      icon: Icons.assessment_rounded,
    ),
    CiccOption(
      title: 'International Womens day Celebration',
      subtitle: 'Events, Gender Sensitization & Celebration Highlights',
      pdfUrl: 'assets/pdf/International_Womens_day_Celebration.pdf',
      icon: Icons.celebration_rounded,
    ),
    CiccOption(
      title: 'UGC_Regulations',
      subtitle: 'UGC Regulations on Prevention & Redressal of Harassment',
      pdfUrl: 'assets/pdf/UGC_Regulations.pdf',
      icon: Icons.menu_book_rounded,
    ),
    CiccOption(
      title: 'Sexual harassment Act 2013',
      subtitle: 'Statutory Sexual Harassment at Workplace Act 2013',
      pdfUrl: 'assets/pdf/Sexual_harassment_Act_2013.pdf',
      icon: Icons.balance_rounded,
    ),
    CiccOption(
      title: 'UGC Saksham Portal Mail',
      subtitle: 'UGC Saksham Portal Registration & Compliance Mail',
      pdfUrl: 'assets/pdf/UGC_Saksham_Portal_Mail.pdf',
      icon: Icons.mark_email_read_rounded,
    ),
  ];

  void _openPdf(BuildContext context, CiccOption option) {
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
          'CICC Details',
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
                    'CICC DETAILS',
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
                    'College Internal Complaints Committee, Guidelines & Annual Reports',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),

                // 8 Option Cards
                ..._options.map((option) => _buildMaroonOptionCard(context, option)),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMaroonOptionCard(BuildContext context, CiccOption option) {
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
