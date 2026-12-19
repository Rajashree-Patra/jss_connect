import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'pdf_viewer_screen.dart';
import '../theme/jss_theme.dart';

class DepartmentWebViewScreen extends StatefulWidget {
  final String title;
  final Uri uri;

  const DepartmentWebViewScreen({
    super.key,
    required this.title,
    required this.uri,
  });

  @override
  State<DepartmentWebViewScreen> createState() =>
      _DepartmentWebViewScreenState();
}

class _DepartmentWebViewScreenState extends State<DepartmentWebViewScreen> {
  late final WebViewController _controller;
  int _loadingProgress = 0;
  bool _openingPdf = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel(
        'JssPdfLink',
        onMessageReceived: (message) => _openPdf(message.message),
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _loadingProgress = progress);
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri != null && _isPdf(uri)) {
              _openPdf(uri.toString());
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageFinished: (_) {
            _installLinkHandler();
            if (mounted) setState(() => _loadingProgress = 100);
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == false || !mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Could not load this official department page.'),
              ),
            );
          },
        ),
      )
      ..loadRequest(widget.uri);
  }

  bool _isPdf(Uri uri) => uri.path.toLowerCase().endsWith('.pdf');

  Future<void> _openPdf(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null || !_isPdf(uri) || _openingPdf || !mounted) return;

    _openingPdf = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => PdfViewerScreen.network(
            title: uri.pathSegments.isEmpty ? widget.title : uri.pathSegments.last,
            uri: uri,
          ),
        ),
      );
    } finally {
      _openingPdf = false;
    }
  }

  Future<void> _installLinkHandler() async {
    await _controller.runJavaScript(r'''(() => {
      if (window.__jssPdfLinksInstalled) return;
      window.__jssPdfLinksInstalled = true;
      const normalizeTargets = () => document.querySelectorAll('a[target="_blank"]').forEach(link => link.target = '_self');
      normalizeTargets();
      new MutationObserver(normalizeTargets).observe(document.documentElement, { childList: true, subtree: true });
      document.addEventListener('click', event => {
        const target = event.target;
        const link = target instanceof Element ? target.closest('a') : target.parentElement.closest('a');
        if (!link || !link.href) return;
        const url = new URL(link.href, location.href);
        if (url.pathname.toLowerCase().endsWith('.pdf')) {
          event.preventDefault();
          event.stopImmediatePropagation();
          JssPdfLink.postMessage(url.href);
        }
      }, true);
      window.open = url => { location.href = url; return null; };
    })();''');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.primaryMaroon,
        foregroundColor: Colors.white,
        title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: Column(
        children: [
          if (_loadingProgress < 100)
            LinearProgressIndicator(
              value: _loadingProgress == 0 ? null : _loadingProgress / 100,
              color: JSSColors.goldenAccent,
              backgroundColor: JSSColors.primaryMaroon.withValues(alpha: 0.12),
            ),
          Expanded(child: WebViewWidget(controller: _controller)),
        ],
      ),
    );
  }
}
