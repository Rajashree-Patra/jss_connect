import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GrievanceScstScreen extends StatelessWidget {
  const GrievanceScstScreen({super.key});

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
    final objectives = [
      'To counsel and guide SC/ ST/OBC students and also help them to manage academic and personal issues of college.',
      'To ensure provisions of an environment where all such students feel safe and secure.',
      'To provide prompt counselling for any emotional emergencies arising on account of any event at the campus.',
      'Resolve the any issues relating to discrimination experienced by the students/ employees in the College.',
      'To ensure protection and reservation as provided in the Constitution of India.',
      'To arrange for special opportunities to enhance the carrier growth.',
      'To aware the SC/ST students regarding various scholarships program of State Govt., AICTE and UGC.',
    ];

    final committeeMembers = [
      {'sl': '1', 'name': 'Dr. P Mallu', 'designation': 'Principal', 'role': 'Chairman', 'email': 'principal@jssateb.ac.in', 'mobile': '99480057349'},
      {'sl': '2', 'name': 'Mr. C S Veeresh', 'designation': 'Administrative Officer', 'role': 'Member', 'email': 'jssateao@gmail.com', 'mobile': '9900928583'},
      {'sl': '3', 'name': 'Dr. S. Prasanna Kumar', 'designation': 'Professor, Dept. of Physics', 'role': 'Convener', 'email': 'prasannakumars@jssateb.ac.in', 'mobile': '9448842583'},
      {'sl': '4', 'name': 'Mr.Manjunath B Talawar', 'designation': 'Asst. Professor, Dept. of CSE', 'role': 'Member', 'email': 'manjunathbtalawar@jssateb.ac.in', 'mobile': '9986428982'},
      {'sl': '5', 'name': 'Mr. T. K. Nagaraja', 'designation': 'Asst. Professor, Dept. of Mech. Engg.', 'role': 'Member', 'email': 'nagarajatk@jssateb.ac.in', 'mobile': '9019766429'},
      {'sl': '6', 'name': 'Mr. Sreenatha M', 'designation': 'Asst. Professor, Dept. of CSE', 'role': 'Member', 'email': 'srinatham@jssateb.ac.in', 'mobile': '9886060949'},
      {'sl': '7', 'name': 'Dr. Nethravathi B', 'designation': 'Assoc. Professor, Dept. of ISE', 'role': 'Member', 'email': 'nethravathib@jssateb.ac.in', 'mobile': '9448802849'},
      {'sl': '8', 'name': 'Ms. Shyamala', 'designation': 'SDA', 'role': 'Member,Office', 'email': 'shyamala@jssateb.ac.in', 'mobile': '080 28611702'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'SC/ST/OBC Cell',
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
                      'SC/ST/OBC',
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
                    'SC/ST/OBC Cell:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Scheduled Castes (SC), Scheduled Tribes (ST) and Other Backward Class (OBC) has been identified as backward groups of Indian Society. They include all the castes, races or tribes, which have been socially, economically and educationally backward. A cell has been established to support and to bring students from such communities to the main stream.\n\nThe SC/ST/OBC cell of JSS Academy of Technical Education, Bengaluru was established in the year 2018 with the purpose to empower the SC/ST/OBC students in the college. The college takes a special interest in facilitating financial support to students belonging to these communities from Government agencies and other sources. They are also encouraged to enroll for career orientation programs, which would equip them with the necessary skills to choose a career option.',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Objectives:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...objectives.map((obj) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon, fontSize: 14)),
                            Expanded(
                              child: Text(
                                obj,
                                style: const TextStyle(fontSize: 13, height: 1.45, fontWeight: FontWeight.w500, color: JSSColors.textDark),
                              ),
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(height: 22),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'Advisory Committee Members:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'In accordance with the university norms, following advisory committee for SC/ST/OBC Cell has been formed.',
                    style: TextStyle(fontSize: 12.5, color: JSSColors.textMuted, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 12),

                  // Table of Members
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Table(
                      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                      border: TableBorder.all(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                      columnWidths: const {
                        0: FixedColumnWidth(44),
                        1: FixedColumnWidth(170),
                        2: FixedColumnWidth(110),
                        3: FixedColumnWidth(180),
                        4: FixedColumnWidth(110),
                      },
                      children: [
                        // Header
                        const TableRow(
                          decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                          children: [
                            Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: Text('SL. NO.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: Text('MEMBERS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: Text('ROLE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: Text('E-MAIL ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                            Padding(padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6), child: Text('MOBILE. NO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          ],
                        ),
                        // Data
                        ...committeeMembers.map((m) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['sl']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: JSSColors.textDark)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(m['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                                    Text(m['designation']!, style: const TextStyle(fontSize: 10.5, color: JSSColors.textMuted, fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['role']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon)),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                                child: Text(m['mobile']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark)),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'The SC/ST/OBC students can approach the Cell for redressal of any grievance(s) regarding academic, administrative or social problems. The member secretary will meet the concerned students, understand their problem and take necessary action and/or render them necessary advice/help to resolve the matter.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'If any, grievance of SC/ST/OBC Students, please click here',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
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
