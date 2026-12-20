import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'calendar_of_events_screen.dart';
import 'professional_bodies_screen.dart';
import 'pdf_viewer_page.dart';

class AcademicsScreen extends StatelessWidget {
  const AcademicsScreen({super.key});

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
    final List<Map<String, dynamic>> categories = [
      {
        'title': 'Departments',
        'subtitle': 'Undergraduate, Postgraduate & Doctoral Ph.D. Departments',
        'icon': Icons.apartment_rounded,
        'category': 'Departments',
        'onTap': (BuildContext ctx) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            const SnackBar(content: Text('Departments & Courses section selected'), behavior: SnackBarBehavior.floating),
          );
        },
      },
      {
        'title': 'Calendar of Events',
        'subtitle': 'VTU Academic Calendars (VI Sem, II & IV Sem, M.Tech-DS)',
        'icon': Icons.calendar_month_rounded,
        'category': 'Calendar of Events',
        'onTap': (BuildContext ctx) {
          Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (context) => const CalendarOfEventsScreen(),
            ),
          );
        },
      },
      {
        'title': 'Professional Bodies',
        'subtitle': 'IEEE Student Branch, CSI, ISTE & Student Chapters',
        'icon': Icons.group_rounded,
        'category': 'Professional Bodies',
        'onTap': (BuildContext ctx) {
          Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (context) => const ProfessionalBodiesScreen(),
            ),
          );
        },
      },
      {
        'title': 'JSS Collaborations and MOU\'S',
        'subtitle': 'Industry linkages, academic MOUs, and research partnerships',
        'icon': Icons.handshake_rounded,
        'category': 'JSS Collaborations',
        'onTap': (BuildContext ctx) {
          _openPdf(ctx, 'JSSATEB Industry MOU Documents (PDF)', 'assets/pdf/mou_documents.pdf');
        },
      },
    ];

    return JSSGeometricBackground(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Academics & Departments',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Explore academic departments, VTU calendar of events, professional student chapters, and industry MOUs.',
            style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          ...categories.map((cat) {
            final title = cat['title'] as String;
            final subtitle = cat['subtitle'] as String;
            final icon = cat['icon'] as IconData;
            final category = cat['category'] as String;
            final onTap = cat['onTap'] as void Function(BuildContext);

            return Container(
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
                  onTap: () => onTap(context),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                          ),
                          child: Icon(icon, color: JSSColors.primaryMaroon, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  category,
                                  style: const TextStyle(
                                    color: JSSColors.primaryMaroon,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: JSSColors.primaryMaroon,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                subtitle,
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
                        const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
