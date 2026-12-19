import 'package:flutter/material.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.description_outlined,
                size: 52,
                color: JSSColors.primaryMaroon.withValues(alpha: 0.65),
              ),
              const SizedBox(height: 12),
              const Text(
                'Circular',
                style: TextStyle(
                  color: JSSColors.primaryMaroon,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Circulars will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: JSSColors.textMuted, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
