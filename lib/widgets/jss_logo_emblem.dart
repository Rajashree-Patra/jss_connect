import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSLogoEmblem extends StatelessWidget {
  final double size;
  const JSSLogoEmblem({super.key, this.size = 38});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: JSSColors.surfaceWhite,
        border: Border.all(color: JSSColors.goldenAccent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: ClipOval(
        child: Image.asset(
          'assets/images/custom_icon.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}
