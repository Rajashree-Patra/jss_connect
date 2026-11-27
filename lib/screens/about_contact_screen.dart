import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_social_media_section.dart';
import '../widgets/jss_geometric_background.dart';

class AboutContactScreen extends StatelessWidget {
  const AboutContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'About JSSATE Bengaluru',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'JSS Mahavidyapeetha & Institution Overview',
            style: TextStyle(color: JSSColors.textMuted, fontSize: 13, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8F3).withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.25)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vision & Mission',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: JSSColors.primaryMaroon,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Vision: To be a recognized institution of excellence in technical education and research, moulding students into competent professionals with ethical values.\n\nMission: To provide rigorous academic programs, state-of-the-art infrastructure, industry interaction, and an environment conducive to innovation and holistic growth.',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8F3).withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.25)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contact Information',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: JSSColors.primaryMaroon,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on, color: JSSColors.primaryMaroon, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'JSS Academy of Technical Education\nDr. Vishnuvardhan Road, Uttarahalli-Kengeri Road,\nBengaluru - 560 060, Karnataka, India',
                        style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.3, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.phone, color: JSSColors.primaryMaroon, size: 20),
                    SizedBox(width: 10),
                    Text(
                      '+91 80 2848 0129 / 2848 2125',
                      style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.email, color: JSSColors.primaryMaroon, size: 20),
                    SizedBox(width: 10),
                    Text(
                      'info@jssateb.ac.in',
                      style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const JSSSocialMediaSection(),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
