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
        'title': 'Calendar of Events - VI SEM 2025-26 (PDF)',
        'subtitle': 'https://jssateb.ac.in/assets/JSSATEB_COE_VI_EVEN_2025-26.pdf',
        'desc': 'VTU Academic Schedule for 6th Semester B.E. students',
        'pdf': 'https://jssateb.ac.in/assets/JSSATEB_COE_VI_EVEN_2025-26.pdf',
      },
      {
        'title': 'Calendar of Events - II & IV SEM 2025-26 (PDF)',
        'subtitle': 'https://jssateb.ac.in/assets/REVISED_%20JSSATEB_COE_II_IV_EVEN_2025-26%20(1).pdf',
        'desc': 'VTU Academic Schedule for 2nd & 4th Semester B.E. students',
        'pdf': 'https://jssateb.ac.in/assets/REVISED_%20JSSATEB_COE_II_IV_EVEN_2025-26%20(1).pdf',
      },
      {
        'title': 'COE-PG-IV-SEM-2025-26 - M.Tech-DS (PDF)',
        'subtitle': 'https://jssateb.ac.in/assets/JSSATEB_Calendar_of_Events_PG_IV%20SEM%20_2025-26%20-%20M.%20Tech%20DS%20Only.pdf',
        'desc': 'Postgraduate Master of Technology in Data Science Calendar',
        'pdf': 'https://jssateb.ac.in/assets/JSSATEB_Calendar_of_Events_PG_IV%20SEM%20_2025-26%20-%20M.%20Tech%20DS%20Only.pdf',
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
              'Calendar of Events & Official Documents (Tap to Open In-App)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Select a semester or program schedule to view and read the official PDF calendar right inside the app.',
              style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ...calendars.map((cal) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: JSSColors.primaryMaroon.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => _openPdf(context, cal['title']!, cal['pdf']!),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.picture_as_pdf,
                                size: 20,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          cal['title']!,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w900,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        margin: const EdgeInsets.only(left: 6),
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: JSSColors.primaryMaroon,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: const Text(
                                          'PDF',
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    cal['subtitle']!,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: JSSColors.textMuted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    cal['desc']!,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: JSSColors.textDark,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.visibility,
                              size: 18,
                              color: JSSColors.primaryMaroon,
                            ),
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
