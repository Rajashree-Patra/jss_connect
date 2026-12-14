import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GrievanceGeneralScreen extends StatelessWidget {
  const GrievanceGeneralScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final committeeMembers = [
      {'sl': '1', 'name': 'Dr. P Mallu', 'role': 'Chairman', 'dept': 'Chemistry', 'pos': 'Principal'},
      {'sl': '2', 'name': 'Dr. B Mahesh', 'role': 'Member', 'dept': 'Chemistry', 'pos': 'Prof.& Head'},
      {'sl': '3', 'name': 'Dr. Shashidhar R', 'role': 'Member', 'dept': 'Physics', 'pos': 'Assoc. Prof.'},
      {'sl': '4', 'name': 'Dr.Mallikarjun P B', 'role': 'Member', 'dept': 'CSE', 'pos': 'Assoc. Prof.'},
      {'sl': '5', 'name': 'Dr. Nagesha', 'role': 'Member', 'dept': 'EIE', 'pos': 'Asst. Prof.'},
      {'sl': '6', 'name': 'Dr. Hemalatha H N', 'role': 'Member', 'dept': 'Civil', 'pos': 'Assoc. Prof.'},
      {'sl': '7', 'name': 'Mr. Veeresh C S', 'role': 'Member Convener', 'dept': 'Office', 'pos': 'Administrative Officer'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'General Grievance Redressal',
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
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'GENERAL',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                        letterSpacing: 0.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 12),
                  const Text(
                    'To ensure transparency in all the activities at different stages, College provides proper mechanism for redressal of grievances. Committees are formed to deal with Grievances at the Institute level related to academic, administrative, ragging and sexual harassment (refer. JSSATEB- Committees- Statutory under governance tab for details)',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Grievance Redressal Committee',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Table of Committee Members
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Table(
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      border: TableBorder.all(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                      columnWidths: const {
                        0: FixedColumnWidth(48),
                        1: FixedColumnWidth(150),
                        2: FixedColumnWidth(130),
                        3: FixedColumnWidth(100),
                        4: FixedColumnWidth(140),
                      },
                      children: [
                        // Header Row
                        const TableRow(
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon,
                          ),
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                              child: Text('SL NO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                              child: Text('NAME', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                              child: Text('ROLE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                              child: Text('DEPT.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                              child: Text('POSITION', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                            ),
                          ],
                        ),
                        // Data Rows
                        ...committeeMembers.map((m) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['sl']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: JSSColors.textDark)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['role']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['dept']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['pos']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark)),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'Grievances by students, staff and parents can be registered using this link:',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: JSSColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      const Text(
                        'Googleform link :',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                      InkWell(
                        onTap: () => _launchUrl(context, 'https://docs.google.com/forms/d/e/1FAIpQLScKI7xHQ03BHbSy2YCsVp6qDuKinhGkGLPeClLAw__dOYJh8g/viewform'),
                        borderRadius: BorderRadius.circular(4),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          child: Text(
                            'CLICK HERE',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFC0392B),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
