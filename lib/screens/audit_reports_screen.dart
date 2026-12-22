import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class AuditReportItem {
  final String title;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const AuditReportItem({
    required this.title,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.assessment_rounded,
  });
}

class AuditReportsScreen extends StatelessWidget {
  const AuditReportsScreen({super.key});

  static const List<AuditReportItem> _reports = [
    AuditReportItem(
      title: '2026-Audit Report',
      subtitle: 'Financial Audit Report 2025-26',
      pdfUrl: 'assets/pdf/Audit Report 2025-26.pdf',
    ),
    AuditReportItem(
      title: '2025-Audit Report',
      subtitle: 'Financial Audit Report 2024-25',
      pdfUrl: 'assets/pdf/Audit Report 2024-25.pdf',
    ),
    AuditReportItem(
      title: '2024-Audit Report',
      subtitle: 'Financial Audit Report 2023-24',
      pdfUrl: 'assets/pdf/Audit Report-2023-24.pdf',
    ),
    AuditReportItem(
      title: '2023-Audit Report',
      subtitle: 'Financial Audit Report 2022-23',
      pdfUrl: 'assets/pdf/Audit-Report-2022-23.pdf',
    ),
    AuditReportItem(
      title: '2022-Audit Report',
      subtitle: 'Financial Audit Report 2021-22',
      pdfUrl: 'assets/pdf/Audit-Report-of-2021.pdf',
    ),
    AuditReportItem(
      title: '2021-Audit Report',
      subtitle: 'Financial & Academic Audit Report 2021',
      pdfUrl: 'assets/pdf/audit1.pdf',
    ),
    AuditReportItem(
      title: '2020-Audit Report',
      subtitle: 'Financial & Academic Audit Report 2020',
      pdfUrl: 'assets/pdf/audit2.pdf',
    ),
  ];

  void _openPdf(BuildContext context, AuditReportItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: item.title,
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
          'Audit Reports',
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
              'Audit Reports',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a specific audit report year below to access official audited statements.',
              style: TextStyle(
                color: JSSColors.textMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            ..._reports.map((item) => _buildReportCard(context, item)),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard(BuildContext context, AuditReportItem item) {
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
                        item.title,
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
