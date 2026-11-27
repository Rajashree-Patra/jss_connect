import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSFooter extends StatelessWidget {
  const JSSFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'JSS Academy of Technical Education',
          style: TextStyle(
            color: JSSColors.goldenAccent,
            fontWeight: FontWeight.bold,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Dr. Vishnuvardhan Road, Uttarahalli-Kengeri Road,\nBengaluru - 560 060, Karnataka, India',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 11.5,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
        const SizedBox(height: 6),
        const Text(
          '© JSSATEB • JSS Connect Mobile Application\nAffiliated to VTU Belagavi & Approved by AICTE.',
          style: TextStyle(
            color: Colors.white60,
            fontSize: 10.5,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}
