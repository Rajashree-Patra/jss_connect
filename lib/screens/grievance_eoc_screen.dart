import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GrievanceEocScreen extends StatelessWidget {
  const GrievanceEocScreen({super.key});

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
      'The objective of this centre is also to provide guidance, counselling, and support in academic, financial, and social matters to vulnerable sections.',
      'It aims to create a socially congenial atmosphere for interaction and promote healthy relationships among students and staff from diverse backgrounds.',
      'It addresses the grievances of the weaker section of society, disseminates information about welfare schemes, and establishes coordination with other organizations to mobilize resources for assisting vulnerable sections.',
      'The centre also seeks to sensitize the academic community about social exclusion and the aspirations of marginalized communities.',
    ];

    final committeeMembers = [
      {'sl': '1', 'name': 'Dr. P Mallu', 'designation': 'Principal', 'role': 'Chairman', 'email': 'principal@jssateb.ac.in', 'mobile': '99480057349'},
      {'sl': '2', 'name': 'Mr. C S Veeresh', 'designation': 'Administrative Officer', 'role': 'Member', 'email': 'jssateao@gmail.com', 'mobile': '9900928583'},
      {'sl': '3', 'name': 'Dr. Mahesh Kumar D', 'designation': 'Professor & Dean Students Welfare', 'role': 'Member', 'email': 'dmaheshkumar@jssateb.ac.in', 'mobile': '9448229773'},
      {'sl': '4', 'name': 'Dr. S. Prasanna Kumar', 'designation': 'Professor, Dept. of Physics', 'role': 'Member', 'email': 'prasannakumars@jssateb.ac.in', 'mobile': '9448842583'},
      {'sl': '5', 'name': 'Dr. Nethravathi B', 'designation': 'Assoc. Professor, Dept. of ISE', 'role': 'Member', 'email': 'nethravathib@jssateb.ac.in', 'mobile': '9448802849'},
      {'sl': '6', 'name': 'Dr.Manjunath Talawar', 'designation': 'Professor, Dept. of CSE', 'role': 'Member-Convener', 'email': 'manjunathbtalawar@jssateb.ac.in', 'mobile': '9986428982'},
      {'sl': '7', 'name': 'Dr. Jayasimha S R', 'designation': 'Assoc. Professor, Dept. of MCA', 'role': 'Member', 'email': 'jayasimhasr@jssateb.ac.in', 'mobile': '8904200327'},
      {'sl': '8', 'name': 'Dr.Abdul Razak B H', 'designation': 'Assistant Professor, Dept. of Civil', 'role': 'Member', 'email': 'abdulrazakbh@jssateb.ac.in', 'mobile': '9743064727'},
      {'sl': '9', 'name': 'Mr. Shivakumara', 'designation': 'Attender- Library', 'role': 'Member', 'email': 'shivakumar@jssateb.ac.in', 'mobile': '7353825041'},
      {'sl': '10', 'name': 'Mr.Thirumangai S', 'designation': 'Student, Dept. of CSE', 'role': 'Student-Member', 'email': 'thirumangaishankar284@gmail.com', 'mobile': '7676139971'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Equal Opportunity Cell',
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
                      'EQUAL OPPORTUNITY CELL',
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
                    'Equal Opportunity Cell(EOC):',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'The Equal Opportunity Cell is dedicated to empowering stakeholders from vulnerable sections, including Scheduled Castes, Scheduled Tribes, Other Backward Classes, Minorities, Women and Persons with Disabilities (PWDs). It actively promotes their participation in all aspects of college life, such as academics, intellectual pursuits, social interactions, and cultural activities.\n\nThrough sustained efforts, the EOC strives to create an inclusive environment where all students and staff members can engage equally. The college remains committed to ensuring equal opportunities for every student and staff member, fostering their holistic development.',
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
                    'In accordance with the university/UGC norms, following advisory committee for Equal Opportunity Cell has been formed.',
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
                        1: FixedColumnWidth(180),
                        2: FixedColumnWidth(110),
                        3: FixedColumnWidth(190),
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
                    'Students and staff members can approach the Equal Opportunity Cell for the redressal of any academic, administrative, or social grievances. The Member Secretary will meet the concerned individuals, understand their problems, and take necessary action and/or offer appropriate advice or assistance to resolve the matter.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'If any, grievance of Equal Opportunity Cell, please click here',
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
                        onTap: () => _launchUrl(context, 'https://docs.google.com/forms/d/e/1FAIpQLSewt8DeVgEBFepJ6vRLPsJONEGVklsOuwkBaTEBHSeLvhOVxg/viewform'),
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
