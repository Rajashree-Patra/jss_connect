import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

import '../theme/jss_theme.dart';

class PdfViewerScreen extends StatelessWidget {
  final String title;
  final Uri? uri;
  final String? assetPath;

  const PdfViewerScreen.network({
    super.key,
    required this.title,
    required Uri this.uri,
  }) : assetPath = null;

  const PdfViewerScreen.asset({
    super.key,
    required this.title,
    required String this.assetPath,
  }) : uri = null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.primaryMaroon,
        foregroundColor: Colors.white,
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: uri != null ? PdfViewer.uri(uri!) : PdfViewer.asset(assetPath!),
    );
  }
}
