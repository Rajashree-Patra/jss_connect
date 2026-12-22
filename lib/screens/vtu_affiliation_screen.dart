import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class VtuYearItem {
  final String year;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const VtuYearItem({
    required this.year,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.workspace_premium_rounded,
  });
}

class VtuAffiliationScreen extends StatelessWidget {
  const VtuAffiliationScreen({super.key});

  static const List<VtuYearItem> _years = [
    VtuYearItem(
      year: '2025-2026',
      subtitle: 'VTU Extension of Approval & Affiliation',
      pdfUrl: 'assets/pdf/VTU-EOA-2025-26-with-digital-sign.pdf',
    ),
    VtuYearItem(
      year: '2024-2025',
      subtitle: 'VTU University Affiliation Letter',
      pdfUrl: 'assets/pdf/VTU-Affiliation-2024-25.pdf',
    ),
    VtuYearItem(
      year: '2023-2024',
      subtitle: 'VTU University Affiliation Letter',
      pdfUrl: 'assets/pdf/VTU-Affiliation-letter-Ay-2023-24.pdf',
    ),
    VtuYearItem(
      year: '2022-2023',
      subtitle: 'VTU Extension of Approval (EOA)',
      pdfUrl: 'assets/pdf/VTU-EOA-22-23.pdf',
    ),
    VtuYearItem(
      year: '2021-2022',
      subtitle: 'VTU Extension of Approval (EOA)',
      pdfUrl: 'assets/pdf/VTU EOA 2021-22.pdf',
    ),
    VtuYearItem(
      year: '2020-2021',
      subtitle: 'VTU Extension of Approval (EOA)',
      pdfUrl: 'assets/pdf/VTU EOA 20-21.pdf',
    ),
    VtuYearItem(
      year: '2019-2020',
      subtitle: 'VTU Extension of Approval (EOA)',
      pdfUrl: 'assets/pdf/VTU-EOA 19-20.pdf',
    ),
  ];

  void _openPdf(BuildContext context, VtuYearItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: 'VTU Affiliation ${item.year}',
          pdfUrl: item.pdfUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'VTU University Affiliation',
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
              'VTU Affiliation & EOA',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a specific academic year below to access affiliation documents.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            ..._years.map((item) => _buildYearCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildYearCard(BuildContext context, VtuYearItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openPdf(context, item),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.4),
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
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                    ),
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
                      Text(
                        item.year,
                        style: const TextStyle(
                          fontSize: 15.5,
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
