import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class CalendarOfEventsScreen extends StatelessWidget {
  const CalendarOfEventsScreen({super.key});

  void _openPdf(BuildContext context, String title, String pdfUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: title,
          pdfUrl: pdfUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final calendars = [
      {
        'title': 'Calendar of Events - VI SEM 2025-26',
        'subtitle': 'VTU Academic Schedule for 6th Semester B.E. students',
        'pdf': 'assets/pdf/COE-VI-SEM-2025-26.pdf',
      },
      {
        'title': 'Calendar of Events - II & IV SEM 2025-26',
        'subtitle': 'VTU Academic Schedule for 2nd & 4th Semester B.E. students',
        'pdf': 'assets/pdf/COE-II-IV-SEM-2025-26.pdf',
      },
      {
        'title': 'COE-PG-IV-SEM-2025-26 - M.Tech-DS',
        'subtitle': 'Postgraduate Master of Technology in Data Science Calendar',
        'pdf': 'assets/pdf/COE-PG-IV-SEM-2025-26-M.Tech-DS.pdf',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Calendar of Events',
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
              'Calendar of Events',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a semester or program schedule to view and read the official PDF calendar.',
              style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ...calendars.map((cal) => Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => _openPdf(context, cal['title']!, cal['pdf']!),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.redAccent.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
                              ),
                              child: const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 24),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cal['title']!,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                      color: JSSColors.primaryMaroon,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    cal['subtitle']!,
                                    style: const TextStyle(
                                      color: JSSColors.textDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.remove_red_eye, color: JSSColors.goldenAccent, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
