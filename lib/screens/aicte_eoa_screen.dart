import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class AicteEoaItem {
  final String year;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const AicteEoaItem({
    required this.year,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.approval_rounded,
  });
}

class AicteEoaScreen extends StatelessWidget {
  const AicteEoaScreen({super.key});

  static const List<AicteEoaItem> _items = [
    AicteEoaItem(
      year: '2026 EOA',
      subtitle: 'AICTE Extension of Approval AY 2025-26',
      pdfUrl: 'assets/pdf/AICTE EOA for AY 2025-26 signed.pdf',
    ),
    AicteEoaItem(
      year: '2025 EOA',
      subtitle: 'AICTE Extension of Approval AY 2024-25',
      pdfUrl: 'assets/pdf/AICTE-EOA-2025.pdf',
    ),
    AicteEoaItem(
      year: '2024 EOA',
      subtitle: 'AICTE Extension of Approval AY 2023-24',
      pdfUrl: 'assets/pdf/AICTE-EOA-2024-25.pdf',
    ),
    AicteEoaItem(
      year: '2023 EOA',
      subtitle: 'AICTE Extension of Approval AY 2022-23',
      pdfUrl: 'assets/pdf/AICTE EOA 2023.pdf',
    ),
    AicteEoaItem(
      year: '2022 EOA',
      subtitle: 'AICTE Extension of Approval AY 2021-22',
      pdfUrl: 'assets/pdf/AICTE EOA 2022.pdf',
    ),
    AicteEoaItem(
      year: '2021 EOA',
      subtitle: 'AICTE Extension of Approval AY 2020-21',
      pdfUrl: 'assets/pdf/AICTE EOA 2021.pdf',
    ),
    AicteEoaItem(
      year: '2020 EOA',
      subtitle: 'AICTE Extension of Approval AY 2019-20',
      pdfUrl: 'assets/pdf/AICTE EOA 2020.pdf',
    ),
  ];

  void _openPdf(BuildContext context, AicteEoaItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: item.year,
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
          'AICTE EOA',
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
              'AICTE Extension of Approval (EOA)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a specific academic year below to access official AICTE Extension of Approval letters.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            ..._items.map((item) => _buildCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, AicteEoaItem item) {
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
