import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ElectronicsCommunicationDepartmentScreen extends StatefulWidget {
  const ElectronicsCommunicationDepartmentScreen({super.key});

  @override
  State<ElectronicsCommunicationDepartmentScreen> createState() => _ElectronicsCommunicationDepartmentScreenState();
}

class _ElectronicsCommunicationDepartmentScreenState extends State<ElectronicsCommunicationDepartmentScreen> {
  final Set<String> _expandedSubSections = {};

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

  void _openImageViewer(BuildContext context, String assetPath, String title) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Container(
          decoration: BoxDecoration(
            color: JSSColors.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: JSSColors.goldenAccent, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                color: JSSColors.primaryMaroon,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                      tooltip: 'Close',
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.image_rounded, size: 48, color: JSSColors.textMuted),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRobustGalleryImage(String basePath) {
    return Image.asset(
      '$basePath.png',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        '$basePath.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, err1, st1) => Image.asset(
          '$basePath.jpeg',
          fit: BoxFit.cover,
          errorBuilder: (context, err2, st2) => Container(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
            child: const Center(
              child: Icon(Icons.image_rounded, size: 32, color: JSSColors.primaryMaroon),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryItem(BuildContext context, String basePath, String caption) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openImageViewer(context, '$basePath.png', caption),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildRobustGalleryImage(basePath),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                color: JSSColors.primaryMaroon,
                child: Text(
                  caption,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    final isExpanded = _expandedSubSections.contains(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              if (isExpanded) {
                _expandedSubSections.remove(title);
              } else {
                _expandedSubSections.add(title);
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: Icon(icon, color: JSSColors.primaryMaroon, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w900,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: JSSColors.primaryMaroon,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  const Divider(color: JSSColors.goldenAccent, height: 1),
                  const SizedBox(height: 10),
                  content,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: JSSColors.textDark,
          fontSize: 12.5,
          height: 1.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildPdfCard(String title, String url) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
          onTap: () => _openPdf(context, title, url),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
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
                              title,
                              style: const TextStyle(
                                fontSize: 13,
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
                      const SizedBox(height: 4),
                      Text(
                        url,
                        style: const TextStyle(
                          fontSize: 10,
                          color: JSSColors.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Electronics and Communication Engg.',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 15,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Top Banner Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [JSSColors.primaryMaroon, JSSColors.deepMaroon],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent),
                        ),
                        child: const Icon(Icons.settings_input_antenna_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Electronics & Communication',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block B • UG & PG (VLSI)',
                              style: TextStyle(
                                color: JSSColors.goldenAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_rounded, color: JSSColors.goldenAccent, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'UG Program - NBA Accredited (01.07.2023 to 30.06.2026)\nPrevious Accreditation: 2007-2010 & 2017-2023',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Featured Image Card
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openImageViewer(context, 'assets/images/ece_img.jpeg', 'ECE Department - Block B'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/ece_img.jpeg',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/ece_img.jpg',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (context, err1, st1) => Image.asset(
                            'assets/images/cse_img.jpeg',
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                            errorBuilder: (context, err, st) => Container(
                              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.settings_input_antenna_rounded, size: 42, color: JSSColors.primaryMaroon),
                                    SizedBox(height: 6),
                                    Text('Save image as: ece_img.jpeg', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 12)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Block B • ECE Dept',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // HOD Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 74,
                        height: 74,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          border: Border.all(color: JSSColors.goldenAccent, width: 2),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/images/hod_ece.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_cse.jpg',
                            fit: BoxFit.cover,
                            alignment: const Alignment(0.0, -0.4),
                            errorBuilder: (context, err, st) => const Icon(
                              Icons.person_rounded,
                              size: 38,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Message From HOD',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Dr. Veerabhadrappa S.T',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Associate Professor & Head',
                              style: TextStyle(
                                color: JSSColors.textMuted,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('hodece@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9482564088', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“The Department of Electronics and Communication Engineering is one of the dynamic departments of the institute. It bequeaths students with the capability to apply knowledge for working proficiently in multidisciplinary teams. The department also bestows leadership and technical expertise, and practise engineering with ethical approaches.\n\n'
                    'The department not only aim to make students technically sound and knowledgeable but also to nurture their wisdom and make them better and more responsible human being. The department strives to deliver, serve society and mankind. The department is happy to note that majority of the students are placed in Core companies and IT sectors. The good number of students are pursuing higher education abroad.”',
                    style: TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 12.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Overview Card (Bulleted points)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.info_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Department Overview',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Started in 1997 with an intake of 60, currently expanded to 180 in the Undergraduate Program (accredited 4 times, recently in 2023-24 for 3 years).\n\n'
                    '• Post Graduate M.Tech course in VLSI Design & Embedded System started in 2021 with an intake of 12 students.\n\n'
                    '• Equipped with well-equipped laboratories, Departmental Library, IEEE-JSSATE Student Branch, ISTE and IETE Student Forums.\n\n'
                    '• Strong R&D Centre approved in July 2014, undertaking research in Power & Control, Signal & Image Processing, VLSI, Communication, Cryptography, WSN, Bio-medical, ML & DL (Faculty published ~300 journals & 150 conference papers).\n\n'
                    '• Faculty achievements include 20 doctorates, 10 pursuing Ph.D., and 96 lakhs in funding from VGST, TEQIP, KCTU, etc.\n\n'
                    '• Robust placement record with ~80% students placed in core and IT companies with an average package of 5 LPA.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.5, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Vision & Mission Card (Numbered 1, 2, 3, 4)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.visibility_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'VISION',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enable the students to achieve academic excellence at par with premier institutes and to meet the requirements of industry and research in the field of Electronics and Communication Engineering.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      Icon(Icons.flag_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'MISSION',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1. Orient the students to meet global challenges in the field of Electronics and Communication Engineering with state-of-the-art facilities and excellent teaching-learning process.\n\n'
                    '2. Impart knowledge in the emerging areas through industry-institute interaction, seminars, workshops, and conferences.\n\n'
                    '3. Provide a strong foundation in core subjects to enable the students for continuous learning and research.\n\n'
                    '4. Facilitate students for soft skills and professional ethics.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Department Sub-Sections & Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
              ),
            ),
            const SizedBox(height: 8),

            // 1. PROGRAM EDUCATIONAL OBJECTIVES
            _buildSectionCard(
              title: 'PROGRAM EDUCATIONAL OBJECTIVES',
              icon: Icons.track_changes_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: FixedColumnWidth(105), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PEO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Objectives :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PEO - 1', 'Graduates will be able to apply fundamental engineering, scientific and mathematical concepts to solve practical problems.'],
                    ['PEO - 2', 'Graduates apply the knowledge gained to solve complex problems in emerging technologies of Electronics Engineering and allied areas.'],
                    ['PEO - 3', 'Graduates develop innovative ideas leading to research and product development.'],
                    ['PEO - 4', 'Graduates exhibit high professional ethics with human values and social responsibilities.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 2. PROGRAM SPECIFIC OUTCOMES
            _buildSectionCard(
              title: 'PROGRAM SPECIFIC OUTCOMES',
              icon: Icons.domain_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: FixedColumnWidth(105), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Specific Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PSO - 1', 'Solve the Engineering problems of Electronics & Communication Engineering in VLSI design, Embedded Systems, Communication Engineering, Power Electronics and Control Systems.'],
                    ['PSO - 2', 'Demonstrate the programming skills using assembly & high level languages to solve Engineering problems.'],
                    ['PSO - 3', 'Design, realize & validate the Electronic systems.'],
                  ].map((row) {
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 3. PROGRAM OUTCOMES
            _buildSectionCard(
              title: 'PROGRAM OUTCOMES',
              icon: Icons.military_tech_rounded,
              content: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('PO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Program Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                  ...[
                    ['PO-1', 'Engineering Knowledge: Apply knowledge of mathematics, natural science, computing, engineering fundamentals and an engineering specialization as specified in WK1 to WK4 respectively to develop to the solution of complex engineering problems.'],
                    ['PO-2', 'Problem analysis: Identify, formulate, review research literature and analyze complex engineering problems reaching substantiated conclusions with consideration for sustainable development. (WK1 to WK4)'],
                    ['PO-3', 'Design/development of solutions: Design creative solutions for complex engineering problems and design/develop systems/components/processes to meet identified needs with consideration for the public health and safety, whole life cost, net zero carbon, culture, society and environment as required. (WK5)'],
                    ['PO-4', 'Conduct investigations of complex problems: Conduct investigations of complex engineering problems using research-based knowledge including design of experiments, modelling, analysis'],
                    ['PO-5', 'Engineering Tool Usage: Create, select and apply appropriate techniques, resources and modern engineering'],
                    ['PO-6', 'The Engineer and The World: Analyze and evaluate societal and environmental aspects while solving complex engineering problems for its impact on sustainability with reference to economy, health, safety, legal framework, culture and environment. (WK1, WK5, and WK7).'],
                    ['PO-7', 'Ethics: Apply ethical principles and commit to professional ethics, human values, diversity and inclusion; adhere to national'],
                    ['PO-8', 'Individual and Collaborative Team work: Function effectively as an individual, and as a member or leader in diverse/multi-disciplinary teams.'],
                    ['PO-9', 'Communication: Communicate effectively and inclusively within the engineering community and society at large, such as being able to comprehend and write effective reports and design documentation, make effective presentations considering cultural, language, and learning differences'],
                    ['PO-10', 'Project Management and Finance: Apply knowledge and understanding of engineering management principles and economic decision-making and apply these to ones own work, as a member and leader in a team, and to manage projects and in multidisciplinary environments'],
                    ['PO-11', 'Life-Long Learning: Recognise the need for, and have the preparation and ability for i) independent and life-long learning ii) adaptability to new and emerging technologies and iii) critical thinking in the broadest context of technological change. (WK8)'],
                  ].map((row) {
                    final parts = row[1].split(': ');
                    final title = parts.isNotEmpty ? parts[0] : '';
                    final desc = parts.length > 1 ? parts.sublist(1).join(': ') : row[1];
                    return TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500),
                              children: [
                                TextSpan(text: '$title: ', style: const TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                                TextSpan(text: desc),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 4. DEPARTMENT ADVISORY BOARD / COMMITTEE
            _buildSectionCard(
              title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
              icon: Icons.group_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent('Department Advisory Committee comprises of Principal, HOD, senior faculty members, an external academician, and two members from industry, two Parent representatives, three alumni members and three student members. The committee will review the academic quality and suggest improvements in the related areas.'),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(2.5), 2: FlexColumnWidth(1)},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('NAME WITH DESIGNATION', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('CATEGORY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {
                          'sl': '1',
                          'name': 'Dr. P Mallu\nPrincipal, JSS Academy of Technical Education, Bengaluru\nE-mail: principal@jssateb.ac.in, Ph No: 9480057349',
                          'cat': 'Internal Academician Chairman'
                        },
                        {
                          'sl': '2',
                          'name': 'Dr. S T Veerabhadrappa\nAssociate Professor & Head, Dept of ECE, JSSATEB\nE-mail: hodece@jssateb.ac.in, Ph No: 9482564088',
                          'cat': 'Internal Academician Convener'
                        },
                        {
                          'sl': '3',
                          'name': 'Dr. Omkar S N\nChief Research Scientist, Dept of Aerospace Engineering, IISC, Bengaluru\nE-mail: omkar@iisc.ac.in, Ph No: 9341028478',
                          'cat': 'External Academician'
                        },
                        {
                          'sl': '4',
                          'name': 'Mr. Sundar\nSenior Technical Manager, Samsung Electronics Ltd., Bengaluru\nE-mail: sundars23@gmail.com, Ph No: 9650583888',
                          'cat': 'Industry'
                        },
                        {
                          'sl': '5',
                          'name': 'Mr. Yeshwant Jembige\nVice President, Springerole India Pvt Ltd.\nE-mail: yashwanth.c@gmail.com, Ph No: 7204591212',
                          'cat': 'Industry/parent'
                        },
                        {
                          'sl': '6',
                          'name': 'Mr. Umashankar\nSr. Manager, Desmet Ballestra Engineering Centre Pvt Ltd.\nE-mail: umashankar.ab@gmail.com, Ph No: 9611322611',
                          'cat': 'Industry/parent'
                        },
                        {
                          'sl': '7',
                          'name': 'Mr. Abhilash Sajjan\nSenior Data Scientist, Mavenir, Bengaluru\nE-mail: sajjan.chandrashekar@mavenir.com, Ph No: 9972922252',
                          'cat': 'Alumni'
                        },
                        {
                          'sl': '8',
                          'name': 'Mr. Deepak Matad\nScientific Officer (D), Bhabha Atomic Research Centre, Mumbai\nE-mail: deepikmathad@gmail.com, Ph No: 7760498790',
                          'cat': 'Alumni'
                        },
                        {
                          'sl': '9',
                          'name': 'Mr. Pradeep G\nDirector (Business Development) Intel-FICE, Bengaluru\nE-mail: pradeep@fice.in, Ph No: 9980136933',
                          'cat': 'Alumni'
                        },
                        {
                          'sl': '10',
                          'name': 'Dr. Aravind H S\nProfessor, Dept of ECE, JSSATEB\nE-mail: aravindhs@jssateb.ac.in, Ph No: 9742265523',
                          'cat': 'Internal Academician Member'
                        },
                        {
                          'sl': '11',
                          'name': 'Mr. Aniketh Shastry\nStudent, JSSATEB\nE-mail: 1JS23EC011@jssateb.ac.in, Ph No: 7795180918',
                          'cat': 'Student'
                        },
                        {
                          'sl': '12',
                          'name': 'Ms. Soujanya Adiga\nStudent, JSSATEB\nE-mail: soujanya.adiga1608@gmail.com, Ph No: 8088879347',
                          'cat': 'Student'
                        },
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['sl']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['name']!, style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row['cat']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildTextContent(
                    'Program Assessment Committee – PAC is constituted to assess the academic process of the program.\n\n'
                    'The following are the roles of the Program Assessment Committee:\n'
                    '1. Assist in framing Course Outcomes and mapping COs to POs / PSOs.\n'
                    '2. Suggest the additional assessment techniques other than CIE.\n'
                    '3. Verify the course and program attainment process.\n'
                    '4. Verify the action plans and their attainment in each course.',
                  ),
                  const SizedBox(height: 12),
                  const Text('Program Assessment Committee Members:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(), 2: IntrinsicColumnWidth()},
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Sl.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name & Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Role', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Dr. S T Veerabhadrappa', 'desig': 'Associate Professor', 'role': 'Member'},
                        {'no': '2', 'name': 'Dr. Saroja S Bhusare', 'desig': 'Associate Professor', 'role': 'Member'},
                        {'no': '3', 'name': 'Mrs. M Kavitha', 'desig': 'Assistant Professor', 'role': 'Convener'},
                      ].map((member) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(member['no']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text('${member['name']} (${member['desig']})', style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(member['role']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // 5. INFRASTRUCTURE FACILITY
            _buildSectionCard(
              title: 'INFRASTRUCTURE FACILITY',
              icon: Icons.home_work_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Excellent infrastructure with the state-of-the-art equipment and laboratory facilities.\n'
                    'Spacious classrooms and well-stocked library.\n'
                    'Research and Project Lab, IoT Lab (Internet of Things).',
                  ),
                  const SizedBox(height: 12),
                  const Text('Details of Lab facilities:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Basic Electrical Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('AE dimmer stat single-phase closed type model 4D-1P, AE dimmer stat three phases closed type model, Wattmeter(upf) for single phase 5A 300v, Wattmeter(upf) for three phase 5A 600V, Rheostat 150ohm, 2A, 3p resistive load-5A (per phase) / 5steps suitable for star and delta connection 5A, Digital Meggar Kit, Demonstration of a cut-out section of the electrical machine (DC machine and synchronous machine), DC regulated power supply.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Digital system Design Lab/Microcontroller', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Digital IC Trainer Kits and Digital IC Testers.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Microprocessor Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Computer: 25 nos., Interfaces for conducting the experiments like (Matrix keyboard interfacing, Seven segment interface, Logical controller interface, Stepper motor interface, ADC and DAC interface, LDR, Relay and Buzzer interface.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Analog Electronics lab/ LIC Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Function Generator (1Mhz, 3Mhz, 20Mhz), Aplab Regulated Bench Dual O/P DC Power supply Model-LD3202, Auto compute LCR meter Model:4910, Dual Trace oscilloscope Model:085020P, 1MHz Sine/Square Generator, Multi waveform Signal Generator Model:MSG2M, Colour Digital Storage Oscilloscope with FFT Model: DSO-025C2, AF Oscillator (Signal Generator 2 MHz) Model: Po-8 Pecific.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Digital Signal Processing/ Embedded Control Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Computer: 25 Nos., MATLAB Version 7.1, SIMULINK Tool Box (Signal / Image Processing, DSP Block sets, Symbolic math, Control System, Filter Design, Communication, Matlab compiler), TMS 320C 6713DSK with CCS, CCS TMS 320 C6000 Full Version (software), DSO Model: DSO-025C2 25Mhz 250Ms/s, Signal generator 2Mhz Model: MSG2M, ALS-SDA-ARMCTXM3-06 ARM CORTEX M3 1768 Evaluation board with USB and power adaptor.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('HDL Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('XILINX ISE 9.2 i s/w, Computer: 20 Nos., US-FND-EXP-PC-Xilinx Foundation Express Software, SIMS-CPLD-DB-CPLD Demonstration / Evaluation Board, SIMS-FPGA-DB-FPGA Demonstration/ Evaluation Board, US-FND-STD-PC (additional license) of XILINX Foundation Express, Simulator, SIMS Microcontroller Development Board, \'C\' Complier with Target Board, Universal FPGA Kit with 400k FPGA prom and interface kits (DC motor, Stepper motor, External Light control with relay Interface, Seven segment display).', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('VLSI/Computer Network Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Cadence university UG/PG Bundle (20Users), Network simulator-2 (open source), Computer: 25 Nos.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('Advanced Communication Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('DSO Color 50 Mhz, 050C5, 25 Mhz, Make: Falcon, DSO 60MHz 2 Channel Model-TDS-1002, 1022B, 210, Make: Tektronik, Power supply: Regulated DC Power supply model-2, Make: ESA, DC Power Supplies LD3202 DUAL, Single DC Regulated Power Supplies 0-32V/2A Model L-3201, Make: Aplab, Function Generator: 20 MHz, 20Vpp, 20db, F.G. Model-2219U, Make: Aplab 1 MHz, 20Vpp, Function Generator 5030-4, Make: Scientific, 3MHz Function Generator (Model 2009), Make: Aplab, OFC Kit: Falcon -Advanced Fibre Optic Communication Trainer Link-B Cable, connecting wire, jig Make Falcon, Microstrips: Ring Resonator (2), Power Divider (2), Direction Coupler (2), Branch line Coupler (2), Loads (4), Detector (2), Connector (3), Microwave signal source (2) Computer: 04 Nos.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('PG/ R&D Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('Computer: 20 Nos. Universal VLSI Board CPLD & FPGA XC2S200 Adaptor module ADP 208-F2S200 with FPGAXC95108C84 US-ISE-FND-6.31(Software), Universal CPLD/FPGA Trainer Board interface 64 Bits I/P 64 Bits O/P stepper motor interface 6 kg.cms LCD Display Interface ADC with Temperature Sensor DC Motor Interface External light control with relay Interface, Chip max Pattern Generator cum logic Analyser DSP Starter kit (DSK) TMS320C6748 with code composer studio.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text('Additional Lab Facility:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          const Padding(padding: EdgeInsets.all(8), child: Text('TEXAS INSTRUMENTS INNOVATION LAB', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                          const Padding(padding: EdgeInsets.all(8), child: Text('CC3100BOOST, Simple link wifi module CC3220, Grove starter kit, TM4C129E crypto connected IOT gateway launch pad, TI DLP Light crafter with beagle bone black, RSLK basic, Tiva C series EK TM4C12, Sensor hub booster pack for Tiva C, CC110L RF booster packs, Boostxl-caapkeu pad, 2G SIM800c Board, 4G SIM7600 Board and Educational Booster pack MKII.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text('Class Room:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 4),
                  _buildTextContent('Department has spacious class rooms with adequate seating capacity. Each class room is provided with Computer system, LCD Projector with screen facility for Audio/ Visual purpose. In addition Green glass board and Podium are provided in each class rooms.'),
                  const SizedBox(height: 14),
                  const Text('Department Library:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 4),
                  _buildTextContent('The department has well maintained library with more than 1130 books. The previous year’s project reports and synopsis are also made available in the department library. Laboratory Manuals, Journals / Magazines, e – journals access, hand outs, conference proceedings are made available in the Department Library. Library is kept open from 9:00 AM to 4:45 PM on all working days (Mon-Fri), and 9:00 AM to 1:00 PM on (Saturday).'),
                  const SizedBox(height: 16),
                  const Text('Photo Gallery:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.4,
                    children: [
                      _buildGalleryItem(context, 'assets/images/ece_basic_electrical_lab', 'Basic Electrical Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_digital_system_lab', 'Digital System Design Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_microprocessor_lab', 'Microprocessor Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_dsp_lab', 'Digital Signal Processing Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_hdl_lab', 'HDL Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_vlsi_lab', 'VLSI Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_adv_comm_lab', 'Advanced Communication Lab'),
                      _buildGalleryItem(context, 'assets/images/ece_classroom', 'Class Room'),
                      _buildGalleryItem(context, 'assets/images/ece_library', 'Library'),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Additional Facility', 'https://jssateb.ac.in/assets/ECE-Additional-Facility.pdf'),
                ],
              ),
            ),

            // 6. TEACHING FACULTY
            _buildSectionCard(
              title: 'TEACHING FACULTY',
              icon: Icons.people_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Faculty List & Details', 'https://jssateb.ac.in/assets/ECE-faculty-list.pdf'),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 780),
                      child: Table(
                        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                        columnWidths: const {
                          0: FixedColumnWidth(30),
                          1: FixedColumnWidth(125),
                          2: FixedColumnWidth(155),
                          3: FixedColumnWidth(100),
                          4: FixedColumnWidth(55),
                          5: FixedColumnWidth(70),
                          6: FixedColumnWidth(75),
                          7: FixedColumnWidth(65),
                          8: FlexColumnWidth(1),
                        },
                        children: [
                          const TableRow(
                            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                            children: [
                              Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Faculty Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Qualification\n(Specialization)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Desig.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('DOJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Assoc.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-Id', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                            ],
                          ),
                          ...[
                            {
                              'no': '1',
                              'name': 'Dr. Aravind H S',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Fault Tolerance and Signal Processing)',
                              'desig': 'Professor',
                              'exp': '28',
                              'doj': '30-10-2014',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/1.JSSATEB-ECE-Profile-Dr.%20Arvind%20H%20S.pdf',
                              'email': 'aravindhs@jssateb.ac.in'
                            },
                            {
                              'no': '2',
                              'name': 'Dr. D Mahesh Kumar',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Bio-Medical Signal Processing)',
                              'desig': 'Professor & Dean Students Welfare',
                              'exp': '30',
                              'doj': '17-07-2000',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/Profile_DMK.pdf',
                              'email': 'dmaheshkumar@jssateb.ac.in'
                            },
                            {
                              'no': '3',
                              'name': 'Dr. Mallikarjuna Swamy S',
                              'qual': 'B.E., M.Tech., Ph.D.\n(VLSI Design and Embedded System)',
                              'desig': 'Professor',
                              'exp': '16',
                              'doj': '05-09-2019',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/JSSATEB-ECE-Profile-DrMalikarjunswamyS.pdf',
                              'email': 'mallikarjunaswamys@jssateb.ac.in'
                            },
                            {
                              'no': '4',
                              'name': 'Dr. Veerabhadrappa S.T',
                              'qual': 'B.E, M.Tech., Ph.D.\n(Biomedical Signal Processing)',
                              'desig': 'Associate Professor & Head',
                              'exp': '31',
                              'doj': '20-12-2000',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/4.%20JSSATEB-ECE-Profile-Dr.%20S%20T%20Veerabhardappa.pdf',
                              'email': 'veerabhadrappast@jssateb.ac.in'
                            },
                            {
                              'no': '5',
                              'name': 'Dr. Veeramma Yatnalli',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Wireless Communication and Image Processing)',
                              'desig': 'Associate Professor',
                              'exp': '28',
                              'doj': '20-09-1999',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/5.%20JSSATEB-ECE-Profile-Dr.%20Veeramma%20Y.pdf',
                              'email': 'veerammayatnalli@jssateb.ac.in'
                            },
                            {
                              'no': '6',
                              'name': 'Dr. Usha S.M',
                              'qual': 'B.E., M.Tech., Ph.D.\n(VLSI Design and Communication)',
                              'desig': 'Associate Professor',
                              'exp': '28',
                              'doj': '19-01-2004',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/6.%20JSSATEB-ECE-Profile-Dr.%20Usha%20S%20M.pdf',
                              'email': 'ushasm@jssateb.ac.in'
                            },
                            {
                              'no': '7',
                              'name': 'Dr. Saroja S. Bhusare',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Low Power VLSI Design)',
                              'desig': 'Associate Professor',
                              'exp': '28',
                              'doj': '28-01-1999',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/7.JSSATEB-ECE-Profile-Dr.%20Saroja%20S%20Bhusare.pdf',
                              'email': 'sarojasbhusare@jssateb.ac.in'
                            },
                            {
                              'no': '8',
                              'name': 'Dr. Poornima N',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Low Power VLSI Design)',
                              'desig': 'Associate Professor',
                              'exp': '28',
                              'doj': '27-08-1998',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/8.JSSATEB-ECE-Profile-Dr.%20Poornima%20N_21st_Jan2025.pdf',
                              'email': 'poorniman@jssateb.ac.in'
                            },
                            {
                              'no': '9',
                              'name': 'Dr. Anuradha M.G',
                              'qual': 'B.E., M.Tech., Ph.D.\n(VLSI Design and Embedded system design)',
                              'desig': 'Associate Professor',
                              'exp': '24',
                              'doj': '21-01-2009',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/11.JSSATEB-ECE-Profile-Dr.%20AnuRaadha%20.pdf',
                              'email': 'anuradhamg@jssateb.ac.in'
                            },
                            {
                              'no': '10',
                              'name': 'Dr. Kavitha M',
                              'qual': 'B.E., M. Tech., Ph.D.\n(VLSI Design and Embedded Systems)',
                              'desig': 'Assistant Professor',
                              'exp': '25',
                              'doj': '27-12-2001',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/12.JSSATEB-ECE-Profile-Mrs%20M%20Kavitha..pdf',
                              'email': 'mkavitha@jssateb.ac.in'
                            },
                            {
                              'no': '11',
                              'name': 'Mrs. Shubha B',
                              'qual': 'B.E., M. Tech., (Ph.D.)\n(VLSI Design and Embedded Systems)',
                              'desig': 'Assistant Professor',
                              'exp': '28',
                              'doj': '11-09-2006',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/13.JSSATEB-ECE-Profile-Mrs%20Shubha%20B.pdf',
                              'email': 'shubhab@jssateb.ac.in'
                            },
                            {
                              'no': '12',
                              'name': 'Mrs. Kavitha H.S',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Industrial Electronics)',
                              'desig': 'Assistant Professor',
                              'exp': '23',
                              'doj': '21-08-2006',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/14.JSSATEB-ECE-Profile-Mrs.H%20S%20Kavitha.pdf',
                              'email': 'kavithahs@jssateb.ac.in'
                            },
                            {
                              'no': '13',
                              'name': 'Mrs. Sheela S.N',
                              'qual': 'B.E., M.S., (Ph.D.)\n(Medical Software)',
                              'desig': 'Assistant Professor',
                              'exp': '21',
                              'doj': '10-10-2005',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/15.JSSATEB-ECE-Profile-Mrs.Sheela%20N%20S.pdf',
                              'email': 'sheelasn@jssateb.ac.in'
                            },
                            {
                              'no': '14',
                              'name': 'Dr. Savitha A.C',
                              'qual': 'B.E., M.Tech., Ph.D.\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '24',
                              'doj': '16-08-2007',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/JSSATEB-ECE-Profile-MrsSavithaAC.pdf',
                              'email': 'savithaac@jssateb.ac.in'
                            },
                            {
                              'no': '15',
                              'name': 'Dr. Suguna G.C',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Digital Electronics and Communication)',
                              'desig': 'Assistant Professor',
                              'exp': '19',
                              'doj': '01-09-2007',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/17.JSSATEB-ECE-Profile-Mrs.Suguna%20G%20C.pdf',
                              'email': 'sugunagc@jssateb.ac.in'
                            },
                            {
                              'no': '16',
                              'name': 'Dr. Ravikumar K.P',
                              'qual': 'B.E., M.Tech., Ph.D.\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '20',
                              'doj': '03-09-2007',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/18.JSSATEB-ECE-Profile-Dr.%20K%20P%20Ravikumar.pdf',
                              'email': 'ravikumarkp@jssateb.ac.in'
                            },
                            {
                              'no': '17',
                              'name': 'Mrs. Sowmya R. Bangari',
                              'qual': 'B.E., M.Tech., (Ph.D.)\n(Applied Electronics)',
                              'desig': 'Assistant Professor',
                              'exp': '19',
                              'doj': '13-09-2008',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/19.JSSATEB-ECE-Profile-Mrs.Sowmya%20R%20Bangari.pdf',
                              'email': 'sowmyarbangari@jssateb.ac.in'
                            },
                            {
                              'no': '18',
                              'name': 'Mrs. Sunita L Shirahatti',
                              'qual': 'B.E., M.Tech., (Ph.D.)\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '24',
                              'doj': '27-07-2011',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/20.JSSATEB-ECE-Profile-Mrs.Sunitha%20L%20Shrihatti%20.pdf',
                              'email': 'sunithalshirahatti@jssateb.ac.in'
                            },
                            {
                              'no': '19',
                              'name': 'Dr. Sangeetha K.N',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Digital Communication Engineering)',
                              'desig': 'Assistant Professor',
                              'exp': '15',
                              'doj': '23-07-2012',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/21.JSSATEB-ECE-Profile-Dr.%20Sangeetha%20K%20N%20.pdf',
                              'email': 'sangeethakn@jssateb.ac.in'
                            },
                            {
                              'no': '20',
                              'name': 'Mrs. Gouri S Katageri',
                              'qual': 'B.E., M.Tech., (Ph.D.)\n(VLSI Design & Embedded Systems)',
                              'desig': 'Assistant Professor',
                              'exp': '14',
                              'doj': '23-07-2012',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/22.JSSATEB-ECE-Profile-Mrs.%20Gouri%20S%20Katageri.pdf',
                              'email': 'gouriskatageri@jssateb.ac.in'
                            },
                            {
                              'no': '21',
                              'name': 'Dr. Anu H',
                              'qual': 'B.E., M. Tech., Ph.D.\n(VLSI and Signal Processing)',
                              'desig': 'Assistant Professor',
                              'exp': '14',
                              'doj': '03-10-2016',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/23.%20JSSATEB-ECE-Profile-Dr.Anu%20H.pdf',
                              'email': 'anuh@jssateb.ac.in'
                            },
                            {
                              'no': '22',
                              'name': 'Dr. Mahendra H N',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Digital Electronics and Communication)',
                              'desig': 'Assistant Professor',
                              'exp': '16',
                              'doj': '05-09-2019',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/24.%20JSSATEB-ECE-Profile-Mr.%20Mahendra%20H%20N.pdf',
                              'email': 'mahendrahn@jssateb.ac.in'
                            },
                            {
                              'no': '23',
                              'name': 'Mrs. Shilpa',
                              'qual': 'B.E., M.Tech.\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '7',
                              'doj': '05-09-2019',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/25.JSSATEB-ECE-Profile-Mrs.Shilpa%20Patil%20_ECE.pdf',
                              'email': 'shilpapatil@jssateb.ac.in'
                            },
                            {
                              'no': '24',
                              'name': 'Ms. Gunasagari G S',
                              'qual': 'B.E., M.Tech.\n(Digital Electronics and Communication)',
                              'desig': 'Assistant Professor',
                              'exp': '10',
                              'doj': '05-09-2019',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/26.JSSATEB-ECE-Profile-Ms.%20Gungasagari%20G%20S.pdf',
                              'email': 'gunasagarigs@jssateb.ac.in'
                            },
                            {
                              'no': '25',
                              'name': 'Dr. Manohar B S',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Power System Engineering)',
                              'desig': 'Assistant Professor',
                              'exp': '12',
                              'doj': '20-12-2019',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/28.JSSATEB-ECE-Profile-Mr.Manohar%20B%20S.pdf',
                              'email': 'manoharbs@jssateb.ac.in'
                            },
                            {
                              'no': '26',
                              'name': 'Mr. Basavaraju N M',
                              'qual': 'B.E., M.Tech.\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '11',
                              'doj': '03-03-2022',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/29.JSSATEB-ECE-Profile-Mr.BASAVARAJU%20N%20M.pdf',
                              'email': 'basavarajunmn@jssateb.ac.in'
                            },
                            {
                              'no': '27',
                              'name': 'Ms. Yashaswini B',
                              'qual': 'B.E., M.Tech. (Ph.D.)\n(Signal Processing and Instrumentation)',
                              'desig': 'Assistant Professor',
                              'exp': '6',
                              'doj': '07-03-2022',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/30.JSSATEB-ECE-Profile-Ms.%20Yashaswini%20B%20M%20.pdf',
                              'email': 'yashaswinib@jssateb.ac.in'
                            },
                            {
                              'no': '28',
                              'name': 'Mrs. Kruthi T S',
                              'qual': 'B.E., M.Tech. (Ph.D.)\n(VLSI Design and Embedded system Design)',
                              'desig': 'Assistant Professor',
                              'exp': '2',
                              'doj': '15-07-2024',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/31.%20JSSATEB-ECE-Profile-Mrs.%20Kruthi%20T%20S.pdf',
                              'email': 'kruthits@jssateb.ac.in'
                            },
                            {
                              'no': '29',
                              'name': 'Dr. Kiran B',
                              'qual': 'B.E., M.Tech., Ph.D.\n(Digital Electronics and Communication)',
                              'desig': 'Assistant Professor',
                              'exp': '14',
                              'doj': '10-02-2025',
                              'assoc': 'Regular',
                              'pdf': 'https://jssateb.ac.in/assets/images/ec/profile/JSSATEB-ECE-Profile-Dr.%20Kiran%20B.pdf',
                              'email': 'kiranb@jssateb.ac.in'
                            },
                          ].map((fac) {
                            return TableRow(
                              decoration: const BoxDecoration(color: Colors.white),
                              children: [
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['no']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['name']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['qual']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['desig']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['exp']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['doj']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['assoc']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                                  child: InkWell(
                                    onTap: () => _openPdf(context, '${fac['name']} Profile', fac['pdf']!),
                                    child: const Text(
                                      'Click Here',
                                      style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['email']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 7. TECHNICAL STAFF
            _buildSectionCard(
              title: 'TECHNICAL STAFF',
              icon: Icons.support_agent_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 700),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FlexColumnWidth(1.6),
                      2: FlexColumnWidth(1.1),
                      3: FlexColumnWidth(1.3),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1.8),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Mrs. Mamatha S', 'qual': 'Diploma', 'desig': 'Programmer', 'exp': '19', 'email': 'mamathas@jssateb.ac.in'},
                        {'no': '2', 'name': 'Mrs. Asharani S', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '15', 'email': 'asharanis@jssateb.ac.in'},
                        {'no': '3', 'name': 'Mr. Mallesha C', 'qual': 'Diploma (BE)', 'desig': 'Instructor', 'exp': '17', 'email': 'malleshc@jssateb.ac.in'},
                        {'no': '4', 'name': 'Mr. Mahadevappa', 'qual': 'Diploma', 'desig': 'Instructor', 'exp': '17', 'email': 'mahadevappa@jssateb.ac.in'},
                        {'no': '5', 'name': 'Mr. Shivaprakash H M', 'qual': 'B.Sc. Electronics', 'desig': 'Instructor', 'exp': '17', 'email': 'hmshivaprakash@jssateb.ac.in'},
                        {'no': '6', 'name': 'Mr. Guruprasad T B', 'qual': 'B E', 'desig': 'Instructor', 'exp': '9', 'email': 'guruprasadtb@jssateb.ac.in'},
                        {'no': '7', 'name': 'Mr. Madhu S', 'qual': 'Diploma (BE)', 'desig': 'Instructor', 'exp': '8', 'email': 'madhus@jssateb.ac.in'},
                      ].map((tech) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(tech['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(tech['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 8. SUPPORTING STAFF
            _buildSectionCard(
              title: 'SUPPORTING STAFF',
              icon: Icons.badge_rounded,
              content: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 700),
                  child: Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FlexColumnWidth(1.6),
                      2: FlexColumnWidth(1.1),
                      3: FlexColumnWidth(1.3),
                      4: FixedColumnWidth(55),
                      5: FlexColumnWidth(1.8),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                        ],
                      ),
                      ...[
                        {'no': '1', 'name': 'Mr Irshad Ahamed', 'qual': 'ITI', 'desig': 'Lab Helper', 'exp': '19', 'email': 'irshadahamed@jssateb.ac.in'},
                        {'no': '2', 'name': 'Mr. Basavanna M', 'qual': 'Diploma', 'desig': 'Lab Helper', 'exp': '09', 'email': 'basavannam@jssateb.ac.in'},
                        {'no': '3', 'name': 'Mrs. Sujatha B A', 'qual': 'Diploma', 'desig': 'Lab Helper', 'exp': '08', 'email': 'sujatha.ajtha@jssateb.ac.in'},
                        {'no': '4', 'name': 'Mr. Manjunatha M', 'qual': 'ITI (Diploma)', 'desig': 'Lab Helper', 'exp': '10', 'email': 'manjunatham@jssateb.ac.in'},
                        {'no': '5', 'name': 'Mr. Jagadish G M', 'qual': 'ITI', 'desig': 'Lab Helper', 'exp': '08', 'email': 'jagadishgm@gmail.com'},
                        {'no': '6', 'name': 'Mrs. Anjala.P', 'qual': 'PUC', 'desig': 'Attender', 'exp': '20', 'email': 'anjalap@jssateb.ac.in'},
                      ].map((supp) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(supp['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(supp['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 9. FDPS/CONFERENCES/WORKSHOPS ORGANIZED
            _buildSectionCard(
              title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
              icon: Icons.event_note_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('FDPs/Conferences/Workshops organized', 'https://jssateb.ac.in/assets/ECE-FDP-Conference-Workshop.pdf'),
                ],
              ),
            ),

            // 10. DEPARTMENT FORUM
            _buildSectionCard(
              title: 'DEPARTMENT FORUM',
              icon: Icons.forum_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Student Forum “ATHARVA”',
                          style: TextStyle(
                            color: JSSColors.primaryMaroon,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'The Department of Electronics & Communication Engineering started the student forum “ATHARVA” on 05.09.2017. The objective of the forum is to provide a common platform for the students to exchange ideas and information on curriculum, employment, higher educational opportunities and emerging trends in technology.',
                          style: TextStyle(
                            color: JSSColors.textDark,
                            fontSize: 12.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Scope & Objectives:',
                          style: TextStyle(
                            color: JSSColors.primaryMaroon,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'The forum provides opportunity to discover hidden talents of students. The forum also gives a platform to exhibit technical skill, presentation skill, and communication skill by organizing various events for students in the technical field.',
                          style: TextStyle(
                            color: JSSColors.textDark,
                            fontSize: 12.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Department Forum Activities', 'https://jssateb.ac.in/assets/images/ec/Dept-Forum-Activities.pdf'),
                ],
              ),
            ),

            // 11. RESEARCH INITIATIVES
            _buildSectionCard(
              title: 'RESEARCH INITIATIVES',
              icon: Icons.biotech_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'VTU Research Centre in the Department of Electronics & Communication Engineering was started in the year 2014, with provision for Ph.D. (Full Time / Part-Time). Since then the research facility is available for research scholars to carry out research in their specific area. Students and research scholars are encouraged to take up interdisciplinary research in various domains like cryptography, Signal and Image Processing, Wireless Sensors Network, Fault Tolerance, VLSI, Communication, Bio-medical Signal Processing, Machine Learning and Deep Learning.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Research Initiatives Details', 'https://jssateb.ac.in/assets/ECE_RESEARCH%20INITIATIVES.UPDATED.pdf'),
                ],
              ),
            ),

            // 12. PLACEMENTS
            _buildSectionCard(
              title: 'PLACEMENTS',
              icon: Icons.trending_up_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Department has excellent placement and around 80% of students are placed in reputed companies with an average package of 5 lakhs.',
                  ),
                  const SizedBox(height: 12),
                  const Text('Placement Statistics (Year Wise):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1.8),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1),
                      4: FlexColumnWidth(1),
                      5: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('Particulars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          Padding(padding: EdgeInsets.all(8), child: Text('2022-23', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2021-22', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2020-21', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2019-20', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('2018-19', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                        ],
                      ),
                      ...[
                        ['No of students', '212', '185', '118', '113', '132'],
                        ['No of students placed', '85', '91', '99', '131', '96'],
                        ['Higher studies', '03', '10', '10', '14', '17'],
                      ].map((row) {
                        return TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                            Padding(padding: const EdgeInsets.all(8), child: Text(row[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                          ],
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Placement Details (Year Wise)', 'https://jssateb.ac.in/assets/ECE-Placement__Details.pdf'),
                ],
              ),
            ),

            // 13. EXTRA-CURRICULAR ACTIVITIES
            _buildSectionCard(
              title: 'EXTRA-CURRICULAR ACTIVITIES',
              icon: Icons.sports_esports_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Students of ECE Department are encouraged to participate in extra-circular activities conducted in the department as well as in other institutes and universities. They have won many prizes in inter-college level.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Extra-Curricular Activities List', 'https://jssateb.ac.in/assets/ECE_Extra-Curricular-Activities..pdf'),
                ],
              ),
            ),

            // 14. EVENTS AND SEMINARS / WORKSHOPS
            _buildSectionCard(
              title: 'EVENTS AND SEMINARS / WORKSHOPS',
              icon: Icons.calendar_today_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'The department conducts co-curricular activities like student development programs, workshops, seminars, Technical Talks to support the curriculum delivery. These events will give exposure in current Electronics topics & technologies and help the students to develop inter personal, communication, team building & leadership and societal skills.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Events/Technical Talks/Workshops', 'https://jssateb.ac.in/assets/ECE-EVENTS-SEMINAR.pdf'),
                ],
              ),
            ),

            // 15. INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING
            _buildSectionCard(
              title: 'INNOVATIONS BY THE FACULTY IN TEACHING AND LEARNING',
              icon: Icons.lightbulb_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'In addition to the chalk and board method of teaching the faculty adopt various methods of teaching such as flipped classroom, on site teaching, case study demonstration, seminar assignments, National Programme on Technology Enhanced Learning (NPTEL) video class room, demonstration through working models and flip grid assignment.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Innovations in TLP', 'https://jssateb.ac.in/assets/images/ec/ECE-DEPARTMENT-Innovative-Teaching-Method1.pdf'),
                ],
              ),
            ),

            // 16. DISTINGUISHED ALUMNI
            _buildSectionCard(
              title: 'DISTINGUISHED ALUMNI',
              icon: Icons.school_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Department has good Alumni network and are working by contributing remarkably in professional, entrepreneurial and research segments. They are helping the students by providing technical assistance, training, technical talks, internships and placements.',
                  ),
                  const SizedBox(height: 12),
                  _buildPdfCard('Distinguished Alumni Details', 'https://jssateb.ac.in/assets/ECE_Distuinished_Alumni-Details..pdf'),
                ],
              ),
            ),

            // 17. PUBLICATIONS
            _buildSectionCard(
              title: 'PUBLICATIONS',
              icon: Icons.menu_book_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextContent(
                    'Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 200+ Articles in Journals / Conferences. Some of the quality publications are listed here.',
                  ),
                  const SizedBox(height: 12),
                  const Text('Papers published in last Ten years:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
                  const SizedBox(height: 6),
                  Table(
                    border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('International Journals', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('International Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          Padding(padding: EdgeInsets.all(8), child: Text('190', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                          Padding(padding: EdgeInsets.all(8), child: Text('100', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/JSSATEB-ECE_DEPARTMENT%20_Publications.pdf'),
                ],
              ),
            ),

            // 18. DEPARTMENT NEWSLETTERS
            _buildSectionCard(
              title: 'DEPARTMENT NEWSLETTERS',
              icon: Icons.newspaper_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Department Enews Letter', 'https://jssateb.ac.in/assets/volume%2011%20issue%201%20(2).pdf'),
                ],
              ),
            ),

            // 19. ADDITIONAL DETAILS (With Achievements, Internship, and Gap Analysis added)
            _buildSectionCard(
              title: 'ADDITIONAL DETAILS',
              icon: Icons.verified_user_rounded,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPdfCard('Achievements Staff and Students Details', 'https://jssateb.ac.in/assets/Achievements-staff-and-students-ECE-DEPARTMENT-JSSATEB..pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('Students INTERNSHIP Details', 'https://jssateb.ac.in/assets/ECE_Internship_1..pdf'),
                  const SizedBox(height: 8),
                  _buildPdfCard('CONTENT BEYOND SYLLABUS & GAP COVERED', 'https://jssateb.ac.in/assets/ECE-GAP-Analysis%20(1).pdf'),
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
