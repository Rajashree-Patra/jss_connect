import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/jss_theme.dart';
import 'jss_campus_image.dart';

class JSSHeroCarousel extends StatefulWidget {
  final VoidCallback onExplorePressed;

  const JSSHeroCarousel({super.key, required this.onExplorePressed});

  @override
  State<JSSHeroCarousel> createState() => _JSSHeroCarouselState();
}

class _JSSHeroCarouselState extends State<JSSHeroCarousel> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  Timer? _timer;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  final List<Map<String, String>> _heroSlides = [
    {
      'title': 'JSS Academy of Technical Education',
      'subtitle': 'Bengaluru Campus • Sprawling 21-Acre Green Oasis',
      'image': 'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80',
    },
    {
      'title': 'Excellence in Technical Education',
      'subtitle': 'Affiliated to VTU Belagavi & Approved by AICTE',
      'image': 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1200&q=80',
    },
    {
      'title': 'State-of-the-Art Laboratories',
      'subtitle': 'Empowering Innovation & Industry-Ready Research',
      'image': 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=1200&q=80',
    },
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );

    _animController.forward();

    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % _heroSlides.length;
          _animController.reset();
          _animController.forward();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _heroSlides[_currentIndex];

    return Container(
      width: double.infinity,
      height: 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Animated Ken Burns Zoom & Crossfade Background
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 1000),
            child: ScaleTransition(
              key: ValueKey<int>(_currentIndex),
              scale: _scaleAnimation,
              child: JSSCampusImage(
                imageUrl: slide['image']!,
                title: slide['title']!,
              ),
            ),
          ),
          // Subtle Dark Editorial Overlay for Typography Readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  JSSColors.primaryMaroon.withValues(alpha: 0.92),
                  Colors.black.withValues(alpha: 0.45),
                  Colors.transparent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: JSSColors.goldenAccent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'OFFICIAL APP • JSSATEB',
                    style: TextStyle(
                      color: JSSColors.primaryMaroon,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  slide['title']!,
                  style: const TextStyle(
                    color: JSSColors.surfaceWhite,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  slide['subtitle']!,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: widget.onExplorePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: JSSColors.goldenAccent,
                    foregroundColor: JSSColors.primaryMaroon,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.explore, size: 16),
                  label: const Text(
                    'Explore Campus & Admissions',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          // Page Indicators
          Positioned(
            top: 16,
            right: 16,
            child: Row(
              children: List.generate(_heroSlides.length, (index) {
                return Container(
                  width: _currentIndex == index ? 18 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: _currentIndex == index ? JSSColors.goldenAccent : Colors.white54,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
