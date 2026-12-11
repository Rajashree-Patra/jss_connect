import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class AcademicsScreen extends StatelessWidget {
  const AcademicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final departments = [
      {'name': 'Computer Science & Engineering', 'code': 'CSE', 'intake': '180'},
      {'name': 'Information Science & Engineering', 'code': 'ISE', 'intake': '120'},
      {'name': 'Electronics & Communication Engg.', 'code': 'ECE', 'intake': '180'},
      {'name': 'Artificial Intelligence & Machine Learning', 'code': 'AI&ML', 'intake': '60'},
      {'name': 'Mechanical Engineering', 'code': 'ME', 'intake': '60'},
      {'name': 'Civil Engineering', 'code': 'CV', 'intake': '60'},
      {'name': 'Electrical & Electronics Engineering', 'code': 'EEE', 'intake': '60'},
      {'name': 'Master of Business Administration', 'code': 'MBA', 'intake': '120'},
      {'name': 'Master of Computer Applications', 'code': 'MCA', 'intake': '60'},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Academics & Departments',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Academics & Departments',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Offering undergraduate, postgraduate, and doctoral programs affiliated with VTU and approved by AICTE.',
              style: TextStyle(color: JSSColors.textMuted, fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            ...departments.map((dept) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                        ),
                        child: Center(
                          child: Text(
                            dept['code']!,
                            style: const TextStyle(
                              color: JSSColors.primaryMaroon,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dept['name']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Sanctioned Intake: ${dept['intake']} seats',
                              style: const TextStyle(
                                color: JSSColors.textMuted,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: JSSColors.goldenAccent),
                    ],
                  ),
                )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
