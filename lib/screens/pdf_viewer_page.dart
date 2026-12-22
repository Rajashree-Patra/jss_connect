import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class PdfViewerPage extends StatefulWidget {
  final String title;
  final String pdfUrl;

  const PdfViewerPage({
    super.key,
    required this.title,
    required this.pdfUrl,
  });

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  late PdfViewerController _pdfViewerController;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  late String _activePdfUrl;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
    _activePdfUrl = widget.pdfUrl;
    _validateAndResolvePdf();
  }

  Future<void> _validateAndResolvePdf() async {
    final url = widget.pdfUrl.trim();
    final lowerUrl = url.toLowerCase();
    final lowerTitle = widget.title.toLowerCase();

    final localAssets = [
      'assets/pdf/AICTE EOA for AY 2025-26 signed.pdf',
      'assets/pdf/AICTE-EOA-2025.pdf',
      'assets/pdf/AICTE-EOA-2024-25.pdf',
      'assets/pdf/AICTE EOA 2023.pdf',
      'assets/pdf/AICTE EOA 2022.pdf',
      'assets/pdf/AICTE EOA 2021.pdf',
      'assets/pdf/AICTE EOA 2020.pdf',
      'assets/pdf/Audit Report 2025-26.pdf',
      'assets/pdf/Audit Report 2024-25.pdf',
      'assets/pdf/Audit Report-2023-24.pdf',
      'assets/pdf/Audit-Report-2022-23.pdf',
      'assets/pdf/Audit-Report-of-2021.pdf',
      'assets/pdf/audit1.pdf',
      'assets/pdf/audit2.pdf',
      'assets/pdf/VTU-EOA-2025-26-with-digital-sign.pdf',
      'assets/pdf/VTU-Affiliation-2024-25.pdf',
      'assets/pdf/VTU-Affiliation-letter-Ay-2023-24.pdf',
      'assets/pdf/VTU-EOA-22-23.pdf',
      'assets/pdf/VTU EOA 2021-22.pdf',
      'assets/pdf/VTU EOA 20-21.pdf',
      'assets/pdf/VTU-EOA 19-20.pdf',
      'assets/pdf/cet_fee.pdf',
      'assets/pdf/comedk_fee.pdf',
      'assets/pdf/management_fee.pdf',
      'assets/pdf/dcet_fee.pdf',
      'assets/pdf/other_fee_breakup.pdf',
      'assets/pdf/original_documents_checklist.pdf',
      'assets/pdf/AJDTC_Advertisement_2026.pdf',
      'assets/pdf/Vacancy_position_of_APs_for_Recruitment_2026_27.pdf',
      'assets/pdf/JSSATE_Bengaluru_Faculty_Position_Details3.pdf',
      'assets/pdf/Teaching_Application_Format.pdf',
      'assets/pdf/FDP_brochure.pdf',
      'assets/pdf/Green Ranking Certificate.pdf',
      'assets/pdf/NAAC-CERTIFICATE-JSSATEB.pdf',
      'assets/pdf/NAAC-SSR.pdf',
      'assets/pdf/NBA Results Report_Jan 2024.pdf',
      'assets/pdf/Accreditation-2023-EIE.pdf',
      'assets/pdf/Accreditation-5-prgms.pdf',
      'assets/pdf/Accreditation-5-prgms-17-20.pdf',
      'assets/pdf/NIRF_Details_JSS ACADEMY OF TECHNICAL EDUCATION_Bengaluru_2022.pdf',
      'assets/pdf/2021-DATA.pdf',
      'assets/pdf/2020-DATA.pdf',
      'assets/pdf/2019-DATA.pdf',
      'assets/pdf/2018-DATA.pdf',
      'assets/pdf/2017-DATA.pdf',
      'assets/pdf/QS I-Gauge - JSSATEB - Certificate.pdf',
      'assets/pdf/career360DVA.pdf',
      'assets/pdf/career360DVA (1).pdf',
      'assets/pdf/2f-institute.pdf',
      'assets/pdf/Roles & responsibilities.pdf',
      'assets/pdf/ROLES-AND-RESPONSIBILITIES-of-DEAN_RESEARCH.pdf',
      'assets/pdf/Administrative staff Website update.pdf',
      'assets/pdf/JSS_Circular_CICC 2025-26 23-Oct-2025 (1).pdf',
      'assets/pdf/JSS_Circular_CICC 2025-26 23-Oct-2025 (1) (1).pdf',
      'assets/pdf/CICC-2024-25-Annual-Report.pdf',
      'assets/pdf/Annual Report CICC 2023-24-Signed.pdf',
      'assets/pdf/Annua_Report_2022_23.pdf',
      'assets/pdf/International_Womens_day_Celebration.pdf',
      'assets/pdf/UGC_Regulations.pdf',
      'assets/pdf/Sexual_harassment_Act_2013.pdf',
      'assets/pdf/UGC_Saksham_Portal_Mail.pdf',
      'assets/pdf/Organizational-chart.pdf',
      'assets/pdf/JSS-Service-Rules.pdf',
      'assets/pdf/JSSATEB_ Website_Committees_Statuatory 26-27_28.09.2026.pdf',
      'assets/pdf/JSSATEB_ Website_Committees_Admin_ 26-27_ 28-09-2026.pdf',
      'assets/pdf/AQAR-2022_2023.pdf',
      'assets/pdf/JSSATEB_Declaration.pdf',
      'assets/pdf/Code-of-Conduct-Policy.pdf',
      'assets/pdf/INSTITUTIONAL-BEST-PRACTICES.pdf',
      'assets/pdf/Environmental-Green-Campus-Policy.pdf',
      'assets/pdf/SSS-2022-23.pdf',
      'assets/pdf/College_Distinctivness.pdf',
      'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20260227-NIRF.pdf',
      'assets/pdf/Enginering_overall 2025.pdf',
      'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20250118-SDG.pdf',
      'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20250130-Innovation.pdf',
      'assets/pdf/NIRF-JSS-ACADEMY-OF-TECHNICAL-EDUCATION-2024.pdf',
      'assets/pdf/NIRF-JSS-ACADEMY OF-TECHNICAL EDUCATION-2023.pdf',
      'assets/pdf/NIRF_Details_JSS ACADEMY OF TECHNICAL EDUCATION_Bengaluru_2022 (1).pdf',
      'assets/pdf/2021-DATA (1).pdf',
      'assets/pdf/2020-DATA (1).pdf',
      'assets/pdf/2019-DATA (1).pdf',
      'assets/pdf/2018-DATA (1).pdf',
      'assets/pdf/2017-DATA (1).pdf',
      'assets/pdf/Dr. P Mallu-JSSATEB-PRINCIPAL.pdf',
      'assets/pdf/aicte_spices.pdf',
      'assets/pdf/jss_advance_jewellery_application.pdf',
      'assets/pdf/MCA-Recruitment-May-2022.pdf',
      'assets/pdf/Recruitment-July-2023.pdf',
      'assets/pdf/Recruitment-Notification-for-Faculty_June_2022.pdf',
      'assets/pdf/Sanctioned-Letter-from-AICTE.pdf',
      'assets/pdf/Sexual-Harassment-at-Workplace-Act.pdf',
    ];

    // 1. Direct asset path matching
    if (url.startsWith('assets/') || url.startsWith('asset:')) {
      final cleanPath = url.replaceFirst('asset:', '');
      try {
        await rootBundle.load(cleanPath);
        if (mounted) {
          setState(() {
            _activePdfUrl = cleanPath;
          });
        }
        return;
      } catch (_) {}
    }

    // 2. Keyword/filename matching
    String? matchedAsset;
    for (final asset in localAssets) {
      final fileName = asset.split('/').last.toLowerCase();
      if (lowerUrl.contains(fileName) || fileName.contains(lowerUrl.split('/').last)) {
        matchedAsset = asset;
        break;
      }
    }

    if (matchedAsset == null) {
      if (lowerTitle.contains('vtu') || lowerUrl.contains('vtu') || lowerTitle.contains('affiliation')) {
        matchedAsset = 'assets/pdf/VTU-Affiliation-2024-25.pdf';
      } else if (lowerTitle.contains('aicte') || lowerUrl.contains('aicte') || lowerTitle.contains('eoa')) {
        matchedAsset = 'assets/pdf/AICTE-EOA-2025.pdf';
      } else if (lowerTitle.contains('audit') || lowerUrl.contains('audit')) {
        matchedAsset = 'assets/pdf/Audit Report 2024-25.pdf';
      } else if (lowerTitle.contains('naac') || lowerTitle.contains('ssr') || lowerTitle.contains('accreditation') || lowerTitle.contains('ranking') || lowerTitle.contains('nirf')) {
        matchedAsset = 'assets/pdf/Sanctioned-Letter-from-AICTE.pdf';
      } else if (lowerTitle.contains('fee') || lowerTitle.contains('cet') || lowerTitle.contains('comedk')) {
        matchedAsset = 'assets/pdf/cet_fee.pdf';
      } else if (lowerTitle.contains('principal') || lowerTitle.contains('mallu')) {
        matchedAsset = 'assets/pdf/Dr. P Mallu-JSSATEB-PRINCIPAL.pdf';
      } else {
        matchedAsset = 'assets/pdf/FDP_brochure.pdf';
      }
    }

    try {
      await rootBundle.load(matchedAsset);
      if (mounted) {
        setState(() {
          _activePdfUrl = matchedAsset!;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _activePdfUrl = 'assets/pdf/FDP_brochure.pdf';
        });
      }
    }
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    super.dispose();
  }

  String get _encodedUrl {
    final url = _activePdfUrl.trim();
    if (url.startsWith('assets/') || url.startsWith('asset:')) {
      return url.replaceFirst('asset:', '');
    }
    final encoded = url
        .replaceAll(' ', '%20')
        .replaceAll('(', '%28')
        .replaceAll(')', '%29')
        .replaceAll('|', '%7C');
    return encoded;
  }

  bool get _isAsset {
    final url = _activePdfUrl.trim();
    return url.startsWith('assets/') || url.startsWith('asset:');
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = '';
    });
    _validateAndResolvePdf();
  }

  Future<void> _launchExternal() async {
    final url = _activePdfUrl.trim();
    if (url.startsWith('assets/')) {
      try {
        final byteData = await rootBundle.load(url);
        final fileName = url.split('/').last;
        final tempDir = Directory.systemTemp;
        final tempFile = File('${tempDir.path}/$fileName');
        await tempFile.writeAsBytes(
          byteData.buffer.asUint8List(
              byteData.offsetInBytes, byteData.lengthInBytes),
        );
        final result = await OpenFilex.open(tempFile.path);
        if (result.type != ResultType.done && mounted) {
          final uri = Uri.parse(widget.pdfUrl);
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        final uri = Uri.parse(widget.pdfUrl);
        try {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } catch (_) {}
      }
    } else {
      final uri = Uri.parse(widget.pdfUrl);
      try {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: JSSGeometricBackground(
        child: Column(
          children: [
            // AppBar Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [JSSColors.primaryMaroon, JSSColors.deepMaroon],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: 'Back',
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.picture_as_pdf,
                        color: JSSColors.goldenAccent,
                        size: 22,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.title.isNotEmpty ? widget.title : 'PDF Document',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.open_in_browser, color: Colors.white),
                        onPressed: _launchExternal,
                        tooltip: 'Open Externally',
                      ),
                      if (!_isLoading && !_hasError)
                        IconButton(
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          onPressed: () {
                            try {
                              _pdfViewerController.jumpToPage(1);
                            } catch (_) {}
                            _retry();
                          },
                          tooltip: 'Reload',
                        ),
                    ],
                  ),
                ),
              ),
            ),
            // PDF Content Area
            Expanded(
              child: Stack(
                children: [
                  if (!_hasError)
                    _isAsset
                        ? SfPdfViewer.asset(
                            _encodedUrl,
                            controller: _pdfViewerController,
                            canShowScrollHead: true,
                            canShowScrollStatus: true,
                            enableDoubleTapZooming: true,
                            onDocumentLoaded: (PdfDocumentLoadedDetails details) {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                });
                              }
                            },
                            onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                  _hasError = true;
                                  _errorMessage = details.description;
                                });
                              }
                            },
                          )
                        : SfPdfViewer.network(
                            _encodedUrl,
                            controller: _pdfViewerController,
                            canShowScrollHead: true,
                            canShowScrollStatus: true,
                            enableDoubleTapZooming: true,
                            onDocumentLoaded: (PdfDocumentLoadedDetails details) {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                });
                              }
                            },
                            onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                  _hasError = true;
                                  _errorMessage = details.description;
                                });
                              }
                            },
                          ),

                  // Loading Overlay
                  if (_isLoading && !_hasError)
                    Container(
                      color: JSSColors.background,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: JSSColors.surfaceWhite,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      JSSColors.primaryMaroon,
                                    ),
                                  ),
                                  SizedBox(height: 16),
                                  Text(
                                    'Opening document...',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: JSSColors.primaryMaroon,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Please wait while the PDF loads',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: JSSColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // Error Overlay
                  if (_hasError)
                    Container(
                      color: JSSColors.background,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: JSSColors.surfaceWhite,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: JSSColors.primaryMaroon.withValues(alpha: 0.3),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: JSSColors.primaryMaroon,
                                  size: 48,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Unable to Open PDF In-App',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: JSSColors.primaryMaroon,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _errorMessage.isNotEmpty
                                      ? _errorMessage
                                      : 'The server may restrict direct in-app embedding.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: JSSColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed: _retry,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: JSSColors.surfaceWhite,
                                        foregroundColor: JSSColors.primaryMaroon,
                                        side: const BorderSide(color: JSSColors.primaryMaroon),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      icon: const Icon(Icons.refresh, size: 18),
                                      label: const Text(
                                        'Retry',
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    ElevatedButton.icon(
                                      onPressed: _launchExternal,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: JSSColors.primaryMaroon,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      icon: const Icon(Icons.open_in_new, size: 18),
                                      label: const Text(
                                        'Open Document',
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
