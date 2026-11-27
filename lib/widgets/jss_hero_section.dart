import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';

class JSSHeroSection extends StatelessWidget {
  final VoidCallback onExplorePressed;
  final Function(int) onNavigateTab;

  const JSSHeroSection({
    super.key,
    required this.onExplorePressed,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 520, // Full immersive height incorporating top branding
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Static Full-bleed Campus Photograph (Clearly Visible)
          Image.asset(
            'assets/images/JSSATE.jpeg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Image.network(
                'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80',
                fit: BoxFit.cover,
              );
            },
          ),
          // Balanced Editorial Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  JSSColors.primaryMaroon.withValues(alpha: 0.92), // Bottom rich maroon for CTA & text
                  JSSColors.primaryMaroon.withValues(alpha: 0.50), // Mid section: college photo clearly visible
                  Colors.black.withValues(alpha: 0.65),          // Top section: bold dark gradient for clear header visibility
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          // Top Organic Branding Header & Hero Content (No enclosing card box)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Organic Header: Menu icon leftmost -> Logo + Name -> Search & Notifications rightmost
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Scaffold.of(context).openDrawer(),
                        icon: const Icon(Icons.menu, color: Colors.white, size: 26),
                        tooltip: 'Open Menu',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: JSSColors.surfaceWhite,
                          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/logo.jpeg',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error2, stackTrace2) => const Center(
                              child: Text(
                                'JSS',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JSS CONNECT',
                            style: TextStyle(
                              color: JSSColors.goldenAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 15.5,
                              letterSpacing: 1.2,
                            ),
                          ),
                          Text(
                            'JSSATE Bengaluru',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Search feature'), behavior: SnackBarBehavior.floating),
                          );
                        },
                        icon: const Icon(Icons.search, color: Colors.white, size: 22),
                        tooltip: 'Search',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: () => onNavigateTab(2), // Updates tab
                        icon: const Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
                        tooltip: 'Notifications',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Hero Headline & CTA
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: JSSColors.goldenAccent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'NAAC A+ GRADE',
                          style: TextStyle(
                            color: JSSColors.primaryMaroon,
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '• Affiliated to VTU Belagavi',
                        style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Inspiring Minds.\nBuilding Futures.',
                    style: TextStyle(
                      color: JSSColors.surfaceWhite,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      height: 1.12,
                      shadows: [
                        Shadow(
                          offset: Offset(0, 1),
                          blurRadius: 4,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Official campus connectivity & information portal for prospective students, parents, and visitors.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontSize: 12.5,
                      height: 1.35,
                      shadows: const [
                        Shadow(
                          offset: Offset(0, 1),
                          blurRadius: 3,
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: onExplorePressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: JSSColors.goldenAccent,
                      foregroundColor: JSSColors.primaryMaroon,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.explore, size: 16),
                    label: const Text(
                      'Explore Admissions & Campus',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
