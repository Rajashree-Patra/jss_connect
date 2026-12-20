import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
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

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    super.dispose();
  }

  String get _encodedUrl {
    final url = widget.pdfUrl.trim();
    if (url.startsWith('assets/') || url.startsWith('asset:')) {
      return url.replaceFirst('asset:', '');
    }
    return Uri.encodeFull(url);
  }

  bool get _isAsset {
    final url = widget.pdfUrl.trim();
    return url.startsWith('assets/') || url.startsWith('asset:');
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = '';
    });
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
                      if (!_isLoading && !_hasError)
                        IconButton(
                          icon: const Icon(Icons.refresh, color: Colors.white),
                          onPressed: () {
                            _pdfViewerController.jumpToPage(1);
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
                                  'Unable to Open PDF',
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
                                      : 'Please check your internet connection and try again.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: JSSColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ElevatedButton.icon(
                                  onPressed: _retry,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: JSSColors.primaryMaroon,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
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
