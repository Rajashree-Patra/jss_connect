import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class RtiScreen extends StatelessWidget {
  const RtiScreen({super.key});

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Right To Information (RTI)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(22),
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
                      'RIGHT-TO-INFORMATION-RTI',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'Principal',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.email_outlined, color: JSSColors.primaryMaroon, size: 18),
                      const SizedBox(width: 8),
                      const Text(
                        'Email: ',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.textDark,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'principal@jssateb.ac.in',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone_outlined, color: JSSColors.primaryMaroon, size: 18),
                      const SizedBox(width: 8),
                      const Text(
                        'Telephone number: ',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.textDark,
                        ),
                      ),
                      const Text(
                        '080-28612565',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: JSSColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      const Text(
                        'Right to Information Act :',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => _launchUrl(context, 'https://rti.gov.in/'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: JSSColors.goldenAccent,
                          foregroundColor: JSSColors.primaryMaroon,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                          elevation: 2,
                        ),
                        child: const Text(
                          'Click here',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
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
