import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class UpdatesScreen extends StatelessWidget {
  final ScrollController? scrollController;

  const UpdatesScreen({super.key, this.scrollController});

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Circulars, News & Events 2026',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Official notifications, VTU circulars, and campus happenings at JSSATE Bengaluru.',
            style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          _buildUpdateCard(
            'VTU Even Semester Examination Guidelines 2026',
            'Detailed circular regarding internal assessment (CIE) marks submission, hall ticket download, and exam hall regulations for 2026 sessions.',
            '20 May 2026',
            'Circular',
          ),
          const SizedBox(height: 14),
          _buildUpdateCard(
            'Campus Recruitment Drive - TCS Ninja & Digital 2026',
            'Eligible 2026 batch engineering students are required to register on the placement portal by 28th May 2026.',
            '18 May 2026',
            'Placements',
          ),
          const SizedBox(height: 14),
          _buildUpdateCard(
            'National Conference on Emerging Trends in AI & IoT',
            'Department of ECE is hosting the annual national conference. Call for research papers is now open.',
            '14 May 2026',
            'Academics',
          ),
          const SizedBox(height: 14),
          _buildUpdateCard(
            'AICTE & VTU Academic Calendar 2025-26',
            'Updated academic schedule outlining commencement of classes, internal test dates, and semester vacation periods.',
            '02 May 2026',
            'Official Notice',
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildUpdateCard(String title, String description, String date, String tag) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: JSSColors.goldenAccent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                date,
                style: const TextStyle(
                  color: JSSColors.goldenAccent,
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: JSSColors.goldenAccent,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12.5,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
