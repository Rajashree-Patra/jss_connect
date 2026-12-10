import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class CareerOpportunityScreen extends StatelessWidget {
  const CareerOpportunityScreen({super.key});

  Future<void> _openPdfAsset(BuildContext context, String label, String fileName) async {
    try {
      final byteData = await rootBundle.load('assets/pdf/$fileName');
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(
          byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

      final result = await OpenFilex.open(tempFile.path);
      if (result.type != ResultType.done && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open PDF ($label): ${result.message}'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('PDF OPEN ERROR: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Unable to open $fileName. Please ensure the file exists in assets/pdf/'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _showFullImage(BuildContext context, String imagePath, String title) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            InteractiveViewer(
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.broken_image_rounded, color: JSSColors.goldenAccent, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          title,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onLinkClick(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label link selected'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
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
          'Career Opportunity',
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
                      'CAREER OPPORTUNITY',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                        letterSpacing: 0.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),

                  // 1. FACULTY POSITIONS @ JSSATE, Bengaluru - 2026
                  _buildPositionCard(
                    context,
                    title: '💥 FACULTY POSITIONS @ JSSATE, Bengaluru - 2026',
                    buttons: [
                      _LinkButton('Click Here : ADVERTISEMENT-FACULTY RECRUITMENT- JUNE 2026', () => _showFullImage(context, 'assets/images/academic_hiring_2026.jpeg', 'Academic Hiring 2026 Advertisement')),
                      _LinkButton('Click Here For Details', () => _openPdfAsset(context, 'Faculty Positions Details 2026', 'Vacancy_position_of_APs_for_Recruitment_2026_27.pdf')),
                      _LinkButton('Click Here For Application', () => _openPdfAsset(context, 'Faculty Positions Application 2026', 'Teaching_Application_Format.pdf')),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // 2. POSITIONS @ JSS Advanced Jewellery Design & Technology Centre
                  _buildPositionCard(
                    context,
                    title: '💥 POSITIONS @ JSS Advanced Jewellery Design & Technology Centre, Bengaluru',
                    buttons: [
                      _LinkButton('Click Here : ADVERTISEMENT-FACULTY RECRUITMENT- JUNE 2025', () => _openPdfAsset(context, 'Jewellery Centre Advertisement', 'AJDTC_Advertisement_2026.pdf')),
                      _LinkButton('Click Here For Application', () => _openPdfAsset(context, 'Jewellery Centre Application 2025', 'jss_advance_jewellery_application.pdf')),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),

                  // Intro Body Paragraph
                  const Text(
                    'Careers at JSSATE, Bengaluru are always inspiring. You will be in the company of an aspiring young team of faculty members and staff. The Management is always supportive in all endeavors. The infrastructure facilities for teaching and research are conducive to excel. JSSATEB has well devised HR policies, which will ensure recognition for excellent performers. JSSATEB extends exceptional support of research and development initiatives at individual and department levels. At JSSATEB, we provide you with every possible opportunity to inspire you to make you traverse beyond what you think might be possible. Fueled by aspirations, we are always growing, and we always find innovative ways of achieving eminence. At JSSATEB, growth is vertical, lateral, incremental and exponential.',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: JSSColors.textDark,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Come and join the JSSATEB family.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.email_outlined, color: JSSColors.primaryMaroon, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(fontSize: 13, color: JSSColors.textDark),
                            children: [
                              TextSpan(text: 'Candidates interested to pursue their career at JSSATEB can send their Curriculum Vitae to '),
                              TextSpan(
                                text: 'principal@jssateb.ac.in',
                                style: TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),

                  // ARCHIVES (OUT OF DATE)
                  const Text(
                    'ARCHIVES (OUT OF DATE)',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  _buildArchiveButton(context, 'Click Here : Advertisement-2026', () => _showFullImage(context, 'assets/images/academic_hiring_2026.jpeg', 'Academic Hiring 2026 Advertisement')),
                  _buildArchiveButton(context, 'Click Here : Advertisement (July 2023)', () => _openPdfAsset(context, 'Recruitment July 2023 Archive', 'Recruitment-July-2023.pdf')),
                  _buildArchiveButton(context, 'Click Here : Advertisement (Nov 2022)', () => _showFullImage(context, 'assets/images/hiring_nov_2022.jpg', 'Faculty Hiring Nov 2022 Advertisement')),

                  const SizedBox(height: 8),
                  _buildArchiveHighlightButton(
                    context,
                    title: '1. RECRUITMENTS at JSSATE,Bengaluru (For More Details Click Here)',
                    onTap: () => _openPdfAsset(context, 'Recruitments June 2022 Details', 'Recruitment-Notification-for-Faculty_June_2022.pdf'),
                  ),
                  _buildArchiveHighlightButton(
                    context,
                    title: '2. RECRUITMENTS at JSSATE,Bengaluru (For More Details Click Here)',
                    onTap: () => _openPdfAsset(context, 'Recruitments Archive 2 Details', 'JSSATE_Bengaluru_Faculty_Position_Details3.pdf'),
                    subtitleButton: _LinkButton('Click Here to Download Application Form', () => _openPdfAsset(context, 'Faculty Application Format', 'JSSMVP_TED_Application_Format_for_Faculty_Post.doc')),
                  ),
                  _buildArchiveHighlightButton(
                    context,
                    title: '3. RECRUITMENTS at JSSATE,Bengaluru (MCA) (For More Details Click Here)',
                    onTap: () => _openPdfAsset(context, 'Recruitments MCA May 2022 Details', 'MCA-Recruitment-May-2022.pdf'),
                    subtitleButton: _LinkButton('Click Here to Download Application Form', () => _openPdfAsset(context, 'MCA Faculty Application Format', 'JSSMVP_TED_Application_Format_for_Faculty_Post_2.doc')),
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

  Widget _buildPositionCard(BuildContext context, {required String title, required List<_LinkButton> buttons}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
            ),
          ),
          const SizedBox(height: 10),
          ...buttons.map((btn) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: btn.onTap,
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: JSSColors.goldenAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      btn.label,
                      style: const TextStyle(
                        color: JSSColors.primaryMaroon,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildArchiveButton(BuildContext context, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.link, color: JSSColors.goldenAccent, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArchiveHighlightButton(
    BuildContext context, {
    required String title,
    required VoidCallback onTap,
    _LinkButton? subtitleButton,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(6),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A), // Blue highlighted style matching web design
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          if (subtitleButton != null) ...[
            const SizedBox(height: 6),
            InkWell(
              onTap: subtitleButton.onTap,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: JSSColors.goldenAccent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  subtitleButton.label,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.bold,
                    fontSize: 11.5,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _LinkButton {
  final String label;
  final VoidCallback onTap;

  _LinkButton(this.label, this.onTap);
}
