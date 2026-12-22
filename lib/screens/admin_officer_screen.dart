import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class StaffMember {
  final String slNo;
  final String name;
  final String designation;
  final String qualification;
  final String experience;
  final String email;
  final String phone;
  final String? imagePath;

  const StaffMember({
    required this.slNo,
    required this.name,
    required this.designation,
    required this.qualification,
    required this.experience,
    required this.email,
    required this.phone,
    this.imagePath,
  });
}

class AdminOfficerScreen extends StatefulWidget {
  const AdminOfficerScreen({super.key});

  @override
  State<AdminOfficerScreen> createState() => _AdminOfficerScreenState();
}

class _AdminOfficerScreenState extends State<AdminOfficerScreen> {
  final Set<int> _expandedIndices = {0, 1, 2, 3}; // All 4 sections expanded by default

  static const List<StaffMember> _adminStaff = [
    StaffMember(slNo: '1', name: 'Dr. P Mallu', designation: 'Principal', qualification: 'PhD', experience: '30 years', email: 'principal@jssateb.ac.in', phone: '9480057349', imagePath: 'assets/images/PRINCIPAL.jpg'),
    StaffMember(slNo: '2', name: 'Sri. Veeresh C S', designation: 'Administrative Officer', qualification: 'B.Com, LLB, KCS', experience: '38 years', email: 'jssateao@gmail.com', phone: '9900928583', imagePath: 'assets/images/2.jpg'),
    StaffMember(slNo: '3', name: 'Mrs. Nethravathy S B', designation: 'Foreman, CSE (Principal’s Office)', qualification: 'DCS, BCA', experience: '26 years', email: 'nethra_raju@hotmail.com', phone: '9845238164', imagePath: 'assets/images/3.jpg'),
    StaffMember(slNo: '4', name: 'Mr. Manjunath N T', designation: 'Office Superintendent', qualification: 'M.A, B.Ed', experience: '21 years', email: 'jssmanjunath@gmail.com', phone: '9886512869', imagePath: 'assets/images/4.jpg'),
    StaffMember(slNo: '5', name: 'Mrs. Usha H L', designation: 'Computer Operator', qualification: 'Diploma CSE, B.Sc (IT)', experience: '15 years', email: 'usha5785@gmail.com', phone: '9535662268', imagePath: 'assets/images/5.jpg'),
    StaffMember(slNo: '6', name: 'Mr. Rajashekaramurthy M S', designation: 'FDA', qualification: 'M.Sc', experience: '15 years', email: 'msraju06@gmail.com', phone: '9449394238', imagePath: 'assets/images/6.jpg'),
    StaffMember(slNo: '7', name: 'Mr. Nagendramurthy D G', designation: 'FDA', qualification: 'M.A, B.Ed', experience: '20 years', email: 'dgndevanur@gmail.com', phone: '9740333712', imagePath: 'assets/images/7.jpg'),
    StaffMember(slNo: '8', name: 'Mrs. Leelavathi H M', designation: 'SDA', qualification: 'DMRT', experience: '15 years', email: 'lellaguruswamy@gmail.com', phone: '9663225287', imagePath: 'assets/images/8.jpg'),
    StaffMember(slNo: '9', name: 'Mr. Bellappa', designation: 'SDA', qualification: 'B.A, M.Lib', experience: '23 years', email: 'dekshabellapa@gmail.com', phone: '9731408372', imagePath: 'assets/images/9.jpg'),
    StaffMember(slNo: '10', name: 'Mrs. Kalavathi T S', designation: 'SDA', qualification: 'BBM', experience: '1 year', email: 'kalats@jssateb.ac.in', phone: '9901495982', imagePath: 'assets/images/10.jpg'),
    StaffMember(slNo: '11', name: 'Mr. Mahesha A M', designation: 'Helper', qualification: 'PUC, ITI', experience: '7 years', email: 'maheshaam@jssateb.ac.in', phone: '9742115113', imagePath: 'assets/images/11.jpg'),
    StaffMember(slNo: '12', name: 'Mr. Mahadevaswamy N M', designation: 'Attender', qualification: 'PUC', experience: '19 years', email: 'mahadevaswamynm@jssateb.ac.in', phone: '9980013143', imagePath: 'assets/images/12.jpg'),
    StaffMember(slNo: '13', name: 'Mr. Revanna V', designation: 'Attender', qualification: 'SSLC', experience: '28 years', email: 'revannajss69@gmail.com', phone: '9535833545', imagePath: 'assets/images/13.jpg'),
    StaffMember(slNo: '14', name: 'Mr. Yogesha H M', designation: 'Attender', qualification: 'PUC', experience: '3.5 years', email: 'yogeshahm@jssateb.ac.in', phone: '890007741', imagePath: 'assets/images/14.jpg'),
  ];

  static const List<StaffMember> _accountsStaff = [
    StaffMember(slNo: '1', name: 'Mr. Nagendran S', designation: 'Office Superintendent', qualification: 'M.Com', experience: '14 years', email: 'nagendran_pp@rediffmail.com', phone: '9742356375', imagePath: 'assets/images/15.jpg'),
    StaffMember(slNo: '2', name: 'Mrs. Rekha', designation: 'FDA', qualification: 'M.Com', experience: '12 years', email: 'rekashree6@gmail.com', phone: '9964927370', imagePath: 'assets/images/16.jpg'),
    StaffMember(slNo: '3', name: 'Mrs. Shobha K V', designation: 'SDA', qualification: 'B.Com', experience: '16 years', email: 'shobha.shubham@gmail.com', phone: '9342116080', imagePath: 'assets/images/17.jpg'),
    StaffMember(slNo: '4', name: 'Mrs. Nandini C G', designation: 'SDA', qualification: 'M.Com', experience: '8 years', email: 'cgnandinimallesh@gmail.com', phone: '9900283985', imagePath: 'assets/images/18.jpg'),
    StaffMember(slNo: '5', name: 'Mr. Ravi S', designation: 'SDA', qualification: 'M.A', experience: '11 years', email: 'ravishivappa1987@gmail.com', phone: '9964937571', imagePath: 'assets/images/19.jpg'),
    StaffMember(slNo: '6', name: 'Mr. Pramod B P', designation: 'SDA', qualification: 'M.Com', experience: '3 years', email: 'Pramodbp.3693@gmail.com', phone: '9164083829', imagePath: 'assets/images/20.jpg'),
    StaffMember(slNo: '7', name: 'Mrs. Maheshwari M', designation: 'SDA', qualification: 'MBA', experience: '2 years', email: 'Maheshwarim228@gmail.com', phone: '9164162642', imagePath: 'assets/images/21.jpg'),
    StaffMember(slNo: '8', name: 'Mrs. Shyamala D', designation: 'SDA', qualification: 'MBA', experience: '2 years', email: 'Shyamalamysore3@gmail.com', phone: '9611882819', imagePath: 'assets/images/22.jpg'),
    StaffMember(slNo: '9', name: 'Mr. Madesha B M', designation: 'SDA', qualification: 'M.Com', experience: '1 year', email: 'madeshjss@gmail.com', phone: '9164630004', imagePath: 'assets/images/23.jpg'),
    StaffMember(slNo: '10', name: 'Mr. Mallesh H M', designation: 'Attender', qualification: 'SSLC', experience: '29 years', email: 'malleshhm1975@gmail.com', phone: '9845688015', imagePath: 'assets/images/24.jpg'),
  ];

  static const List<StaffMember> _examStaff = [
    StaffMember(slNo: '1', name: 'Mr. Nataraju D', designation: 'Office Superintendent', qualification: 'B.Com', experience: '27 years', email: 'exams@jssateb.ac.in', phone: '9482229499', imagePath: 'assets/images/25.jpg'),
    StaffMember(slNo: '2', name: 'Mr. B R Naveen', designation: 'Office Superintendent', qualification: 'B.Com., MBA', experience: '5 Months', email: 'brnaveen@jssateb.ac.in', phone: '8095759574', imagePath: 'assets/images/26.png'),
    StaffMember(slNo: '3', name: 'Mr. Jaishankar', designation: 'FDA', qualification: 'BA', experience: '26 years', email: 'jaishankar@jssateb.ac.in', phone: '9449130849', imagePath: 'assets/images/27.jpg'),
    StaffMember(slNo: '4', name: 'Mr. Prasanna kumar', designation: 'Attender', qualification: 'SSLC', experience: '20 years', email: 'prasannakumar@jssateb.ac.in', phone: '9986422407', imagePath: 'assets/images/28.jpg'),
  ];

  static const List<StaffMember> _maintenanceStaff = [
    StaffMember(slNo: '1', name: 'Dr. Siddappa P. N', designation: 'Asst. Professor & Maintenance Engineer', qualification: 'Ph.D', experience: '23 years', email: 'siddappapn@jssateb.ac.in', phone: '8951545074', imagePath: 'assets/images/29.png'),
    StaffMember(slNo: '2', name: 'Mr. Manjesh K S', designation: 'Instructor - Documentation', qualification: 'Diploma', experience: '19 years', email: 'manjeshksjssate@gmail.com', phone: '9482074790', imagePath: 'assets/images/30.png'),
    StaffMember(slNo: '3', name: 'Mr. Jadeswamy M', designation: 'Instructor – Overall Coordination', qualification: 'Diploma', experience: '20 years', email: 'jadeswamy@gmail.com', phone: '9008889207', imagePath: 'assets/images/31.jpg'),
    StaffMember(slNo: '4', name: 'Mr. Nandeesha G', designation: 'General Maintenance Staff', qualification: 'SSLC', experience: '10 years', email: 'nandeeshg902@gmail.com', phone: '9008076902', imagePath: 'assets/images/32.jpg'),
    StaffMember(slNo: '5', name: 'Mr. Yogesh K S', designation: 'General Maintenance Staff', qualification: 'SSLC', experience: '12 years', email: 'Yogimalleh@gmail.com', phone: '9620525025', imagePath: 'assets/images/33.png'),
    StaffMember(slNo: '6', name: 'Mr. Ramesha S', designation: 'Electrical / Utility Staff', qualification: 'ITI', experience: '9 years', email: 'rameshas@jssateb.ac.in', phone: '9025977385', imagePath: 'assets/images/34.png'),
    StaffMember(slNo: '7', name: 'Mr. Kirana S', designation: 'Electrical / Utility Staff', qualification: 'ITI', experience: '10 years', email: 'kiransmysore222@gmail.com', phone: '9110219896', imagePath: 'assets/images/35.jpg'),
    StaffMember(slNo: '8', name: 'Mr. Rajesha D D', designation: 'Driver', qualification: 'SSLC', experience: '22 years', email: 'rajeshadd1976@gmail.com', phone: '9900622280', imagePath: 'assets/images/36.jpg'),
    StaffMember(slNo: '9', name: 'Mr. Jayakumar B S', designation: 'Driver', qualification: 'SSLC', experience: '18 years', email: 'jayakumar3069@gmail.com', phone: '9880196186', imagePath: 'assets/images/37.jpg'),
    StaffMember(slNo: '10', name: 'Mr. Prashad N', designation: 'Driver', qualification: 'SSLC', experience: '2 years', email: '', phone: ''),
    StaffMember(slNo: '11', name: 'Mr. Madankumar S', designation: 'Driver', qualification: 'SSLC', experience: 'N/A', email: '', phone: ''),
  ];

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  Future<void> _launchEmail(String email) async {
    if (email.isEmpty) return;
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    try {
      await launchUrl(emailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch email: $e');
    }
  }

  Future<void> _launchPhone(String phone) async {
    if (phone.isEmpty) return;
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(RegExp(r'[^0-9+]'), ''),
    );
    try {
      await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch phone: $e');
    }
  }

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

  void _showImagePreviewDialog(BuildContext context, String imgPath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imgPath,
                fit: BoxFit.contain,
              ),
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final divisions = [
      {'title': 'ADMINISTRATIVE SECTION', 'staff': _adminStaff},
      {'title': 'ACCOUNTS SECTION', 'staff': _accountsStaff},
      {'title': 'EXAM SECTION', 'staff': _examStaff},
      {'title': 'MAINTENANCE SECTION', 'staff': _maintenanceStaff},
    ];

    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Administrative Section',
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
                // Main Heading
                const Center(
                  child: Text(
                    'ADMINISTRATIVE SECTION',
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
                    'Staff Directory, Administrative Branches & Maintenance Office',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 18),

                // Administrative Staff Details Document Button Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: JSSColors.goldenAccent,
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Official Staff Document',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          _openPdf(
                            context,
                            'Administrative Staff Details',
                            'assets/pdf/Administrative staff Website update.pdf',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: JSSColors.primaryMaroon,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        icon: const Icon(
                          Icons.picture_as_pdf_rounded,
                          size: 18,
                          color: JSSColors.goldenAccent,
                        ),
                        label: const Text(
                          'Administrative staff details: Click here to view',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 4 Divisions Accordion List (ATAL FDP Design Tile Pattern)
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: divisions.length,
                  itemBuilder: (context, index) {
                    final division = divisions[index];
                    final isExpanded = _expandedIndices.contains(index);
                    final title = division['title'] as String;
                    final staffList = division['staff'] as List<StaffMember>;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.96),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.65),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            InkWell(
                              onTap: () => _toggleExpansion(index),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 15,
                                ),
                                decoration: const BoxDecoration(
                                  color: JSSColors.primaryMaroon,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '$title (${staffList.length})',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.4,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      isExpanded
                                          ? Icons.remove_rounded
                                          : Icons.add_rounded,
                                      color: JSSColors.goldenAccent,
                                      size: 22,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            AnimatedCrossFade(
                              firstChild: const SizedBox.shrink(),
                              secondChild: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                color: Colors.white,
                                child: Column(
                                  children: staffList.map((member) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: JSSColors.background,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (member.imagePath != null && member.imagePath!.isNotEmpty) ...[
                                            GestureDetector(
                                              onTap: () => _showImagePreviewDialog(context, member.imagePath!),
                                              child: Container(
                                                width: 60,
                                                height: 60,
                                                margin: const EdgeInsets.only(right: 12),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(
                                                    color: JSSColors.goldenAccent,
                                                    width: 1.2,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black.withValues(alpha: 0.08),
                                                      blurRadius: 4,
                                                      offset: const Offset(0, 2),
                                                    ),
                                                  ],
                                                ),
                                                clipBehavior: Clip.antiAlias,
                                                child: Image.asset(
                                                  member.imagePath!,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) => const Icon(
                                                    Icons.person_rounded,
                                                    color: JSSColors.primaryMaroon,
                                                    size: 32,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                                      decoration: BoxDecoration(
                                                        color: JSSColors.primaryMaroon,
                                                        borderRadius: BorderRadius.circular(4),
                                                      ),
                                                      child: Text(
                                                        '#${member.slNo}',
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Text(
                                                        member.name,
                                                        style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.bold,
                                                          color: JSSColors.primaryMaroon,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  member.designation,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                    color: JSSColors.goldenAccent,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  'Qualification: ${member.qualification} • Experience: ${member.experience}',
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                    color: JSSColors.textMuted,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    if (member.email.isNotEmpty)
                                                      InkWell(
                                                        onTap: () => _launchEmail(member.email),
                                                        child: Row(
                                                          children: [
                                                            const Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                                                            const SizedBox(width: 4),
                                                            Text(
                                                              member.email,
                                                              style: const TextStyle(
                                                                fontSize: 11,
                                                                color: JSSColors.primaryMaroon,
                                                                fontWeight: FontWeight.bold,
                                                                decoration: TextDecoration.underline,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    if (member.email.isNotEmpty && member.phone.isNotEmpty)
                                                      const SizedBox(width: 12),
                                                    if (member.phone.isNotEmpty)
                                                      InkWell(
                                                        onTap: () => _launchPhone(member.phone),
                                                        child: Row(
                                                          children: [
                                                            const Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                                                            const SizedBox(width: 4),
                                                            Text(
                                                              member.phone,
                                                              style: const TextStyle(
                                                                fontSize: 11,
                                                                color: JSSColors.textDark,
                                                                fontWeight: FontWeight.w600,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              crossFadeState: isExpanded
                                  ? CrossFadeState.showSecond
                                  : CrossFadeState.showFirst,
                              duration: const Duration(milliseconds: 220),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
