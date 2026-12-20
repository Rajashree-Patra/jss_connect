import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Messages',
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
              const Center(
                child: Text(
                  'Messages',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Messages from His Holiness & Institutional Leaders',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Placeholder Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.forum_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 22,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Institutional Messages',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: JSSColors.goldenAccent,
                      height: 24,
                      thickness: 1,
                    ),
                    Text(
                      'Messages content will be updated here.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: JSSColors.textDark,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
