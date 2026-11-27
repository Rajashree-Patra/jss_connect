import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSEditorialBadgesCollage extends StatelessWidget {
  const JSSEditorialBadgesCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Editorial header tag
        Row(
          children: [
            Container(
              width: 24,
              height: 2.5,
              color: JSSColors.primaryMaroon,
            ),
            const SizedBox(width: 8),
            const Text(
              'ACCREDITATIONS & RECOGNITIONS',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Cardless Asymmetric Collage Layout (One big, others structured artfully)
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left Hero Badge (Larger focal point)
            Expanded(
              flex: 4,
              child: SizedBox(
                height: 95,
                child: Image.asset(
                  'assets/images/naac.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Text('NAAC A+', style: TextStyle(fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Middle Column: AICTE & NIRF Stacked (Increased size slightly)
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  SizedBox(
                    height: 50,
                    child: Image.asset(
                      'assets/images/aicte.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text('AICTE', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 50,
                    child: Image.asset(
                      'assets/images/nirf.jpg',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text('NIRF', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Right Column: SJY & The Week Stacked
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: Image.asset(
                      'assets/images/sjy.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text('JSS SJY', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 40,
                    child: Image.asset(
                      'assets/images/the-week.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text('The Week', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
