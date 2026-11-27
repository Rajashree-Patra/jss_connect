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
      child: Image.asset(
        'assets/images/logo.png',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Try loading logo.jpeg if logo.png is not found
          return Image.asset(
            'assets/images/logo.jpeg',
            fit: BoxFit.cover,
            errorBuilder: (context, error2, stackTrace2) {
              // Fallback to official circular seal representation if asset image is not yet added
              return Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: JSSColors.primaryMaroon, width: 2),
                  color: JSSColors.surfaceWhite,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'JSS',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                      Container(
                        width: size * 0.6,
                        height: 1,
                        color: JSSColors.goldenAccent,
                      ),
                      const Text(
                        'BENGALURU',
                        style: TextStyle(
                          color: JSSColors.darkBlueGrey,
                          fontSize: 6,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
