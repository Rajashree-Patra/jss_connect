import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class VisionMissionScreen extends StatelessWidget {
  const VisionMissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Vision, Mission & Quality Policy',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Title
              const Center(
                child: Text(
                  'VISION, MISSION AND QUALITY POLICY',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 14),

              // Introductory Establishment Paragraph Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Text(
                  'JSS Academy of Technical Education (JSSATE) was established in the year 1997 at Bengaluru and is under the umbrella of JSS Mahavidyapeetha, Mysuru. JSSATE is the result of the vision of our President, His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji to proactively participate in establishing a world class Institution for Technical Education. The Campus is located on a sprawling 21.17 acres land surrounded by lush green plantation on the South-Western edge of Bengaluru City. The institution is affiliated to Visvesvaraya Technological University (VTU), Belagavi, India.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: JSSColors.textDark,
                    height: 1.55,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Section: Vision Title
              const Text(
                'Vision',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),

              // Vision Banner (Maroon background with quote badge)
              _buildMaroonQuoteCard(
                bullets: [
                  'To be among the finest Institutions providing Engineering and Management Education empowered with research, innovation and entrepreneurship.',
                ],
              ),
              const SizedBox(height: 24),

              // Section: Mission Title
              const Text(
                'Mission',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),

              // Mission Banner (Maroon background with quote badge)
              _buildMaroonQuoteCard(
                bullets: [
                  'Strive towards Excellence in teaching–learning process and nurture personality development.',
                  'Encourage Research, Innovation & Entrepreneurship.',
                  'Train to uphold highest ethical standards in all activities.',
                ],
              ),
              const SizedBox(height: 24),

              // Section: Quality Policy Title
              const Text(
                'Quality Policy',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 10),

              // Quality Policy Banner (Maroon background with quote badge)
              _buildMaroonQuoteCard(
                bullets: [
                  'Achieve Excellence in Technical Education, Research and Consultancy through an Outcome Based Education',
                  'Focus on Continuous Improvement and Innovation by Benchmarking Against the Global Best Practices.',
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget to build Vision, Mission and Quality Policy cards with Maroon background and quote icon
  Widget _buildMaroonQuoteCard({required List<String> bullets}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: JSSColors.goldenAccent,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quote Icon in white circle with maroon quote symbol
          Container(
            width: 38,
            height: 38,
            margin: const EdgeInsets.only(top: 2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.format_quote_rounded,
                color: JSSColors.primaryMaroon,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Bullet Points Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: bullets.map((bullet) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(
                          color: JSSColors.goldenAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          bullet,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
