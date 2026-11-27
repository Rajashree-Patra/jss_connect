
import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSCampusImage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final BoxFit fit;

  const JSSCampusImage({
    super.key,
    required this.imageUrl,
    required this.title,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imageUrl,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: JSSColors.primaryMaroon,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.school,
                color: JSSColors.goldenAccent,
                size: 36,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              const Text(
                'JSSATE Bengaluru Campus',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
