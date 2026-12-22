import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GreenSection {
  final String title;
  final IconData icon;
  final String content;
  final String? imageAsset;

  const GreenSection({
    required this.title,
    required this.icon,
    required this.content,
    this.imageAsset,
  });
}

class GreenInitiativesScreen extends StatefulWidget {
  const GreenInitiativesScreen({super.key});

  @override
  State<GreenInitiativesScreen> createState() => _GreenInitiativesScreenState();
}

class _GreenInitiativesScreenState extends State<GreenInitiativesScreen> {
  final Set<int> _expandedIndices = {};

  static const List<String> _galleryImages = [
    'assets/images/g1.png',
    'assets/images/g2.png',
    'assets/images/g3.png',
    'assets/images/g4.png',
    'assets/images/g5.jpg',
    'assets/images/g6.jpg',
  ];

  static const List<GreenSection> _sections = [
    GreenSection(
      title: 'ECO FRIENDLY CAMPUS',
      icon: Icons.park_rounded,
      imageAsset: 'assets/images/JSSATE.jpeg',
      content:
          'The campus adopted sustainable ideas in all its activities. It is designed and maintained with green paths for the student to commute.',
    ),
    GreenSection(
      title: 'RECYCLE OF NON-DEGRADABLE WASTES',
      icon: Icons.recycling_rounded,
      content:
          'Recycle of solid waste - Non-degradable wastes: Metals, plastics and glass are recycled by giving them to approved scrap vendors.',
    ),
    GreenSection(
      title: 'WATER HARVESTING',
      icon: Icons.water_drop_rounded,
      content:
          'The campus is in rolling terrain with catchment area of 85,672 square meter. Annually approximate 64,000 litres of rain water received in campus. Rain water received systematically harvested to recharge the bore wells. Efficient storm water drainages system collects the rain water and recharge the ground water at different locations of campus. Recharge pits are constructed at different locations along the storm water drain.',
    ),
    GreenSection(
      title: 'ARTIFICIAL ECOSYSTEM',
      icon: Icons.pool_rounded,
      imageAsset: 'assets/images/pr1.jpg',
      content:
          'An artificial ecosystem created in the campus using treated waste water and lush vegetation. Lake, with storage capacity of 1.35 million liters is, filled with rain water and treated waste water, houses the aquatic animal like fish, pond duck, indigenous birds and other animals.',
    ),
    GreenSection(
      title: 'GREEN WASTE COMPOSTING',
      icon: Icons.compost_rounded,
      imageAsset: 'assets/images/gh4.jpg',
      content:
          'Domestic, green and biodegradable waste collected from, hostels and residential facilities on the campus. Trimmed away branches, dried leaves, and all manner of garden waste are composted in designated compost pits. The manure used as fertilizer for gardening.',
    ),
    GreenSection(
      title: 'DIGITAL CAMPUS',
      icon: Icons.devices_rounded,
      content:
          'A digital campus includes both digital administration and academic management. Enterprise Resource Planning (ERP) software used in the campus to oversee both administration and academic activates. Digital administration termed as e-Administration, or electronic administration is being practice in the campus with an objective of converting the traditional office or paper processes into electronic processes. The goal of this initiative is to create a paperless office. Academic management system encompasses the online platform to execute academic plans, manage time-tables, mark student attendance, capture feedback from students and faculty, generate letters, manage student activity, parent information system and record student disciplinary actions.',
    ),
    GreenSection(
      title: 'INTEGRATED WASTE MANAGEMENT',
      icon: Icons.delete_sweep_rounded,
      content:
          'Waste collected at different blocks and hostels are segregated and stored in designated bins at one place. Non-degradable wastes are collected and transported by city corporation garbage collectors.',
    ),
    GreenSection(
      title: 'ENERGY EFFICIENT BUILDING',
      icon: Icons.lightbulb_outline_rounded,
      content:
          'All blocks in the campus are designed to consume less electricity during day. Sufficient air circulation and natural light available throughout the day. Wet areas are segregated to reduce the water usage.',
    ),
    GreenSection(
      title: 'AVENUE PLANTATION',
      icon: Icons.nature_people_rounded,
      imageAsset: 'assets/images/pr6.jpg',
      content:
          'The aesthetics of campus roads improved due to the avenue plantation. Both sides of the 920 meter road are planted with different trees and plants.',
    ),
    GreenSection(
      title: 'SUSTAINABLITY AWARENESS',
      icon: Icons.campaign_rounded,
      content:
          'Placard, signage and awareness quotes about plastic usage, water conservation, electricity, carbon emission are installed at vital places to bring the awareness among students and faculty members. JSS Run – Green marathon organized to create the green awareness among the local community.',
    ),
  ];

  static const List<String> _keyPractices = [
    'Recycle of solid waste - Non-degradable wastes',
    'Water harvesting',
    'Artificial ecosystem',
    'Green waste composting',
    'Digital Campus',
    'E-Vehicle (EV) usage in campus',
    'Integrated waste management',
    'Energy efficient building',
    'Avenue plantation',
  ];

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  void _showImagePreviewDialog(BuildContext context, String imgPath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imgPath,
                fit: BoxFit.contain,
              ),
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'JSSATEB Green Initiatives',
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
              // Main Heading Title
              const Center(
                child: Text(
                  'JSSATEB GREEN INITIATIVES',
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

              // Hero Overview Card (1st part)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.eco_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Environmental Protection Policy',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'JSSATEB, located in the southern part of Bengaluru which is claimed to be one of the top bio diversity hot spot of the Bengaluru is committed to the protection of environment, responsible and efficient use of natural resources under its permissible limits. The Institution is practicing efficient use of natural resources to embrace pollution prevention and committing itself for sustainable development by initiating green policy.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              // Green Campus Image Gallery (g1 to g6) displayed right after 1st part
              const SizedBox(height: 20),
              const Text(
                'Green Campus Photo Gallery',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _galleryImages.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.35,
                ),
                itemBuilder: (context, index) {
                  final imgPath = _galleryImages[index];
                  return GestureDetector(
                    onTap: () => _showImagePreviewDialog(context, imgPath),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        imgPath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            child: const Center(
                              child: Icon(
                                Icons.image_rounded,
                                color: JSSColors.primaryMaroon,
                                size: 32,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Highlights Metrics Cards
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      '85,672 m²',
                      'Catchment Area',
                      Icons.water_drop_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMetricCard(
                      '1.35M L',
                      'Green Lake Capacity',
                      Icons.pool_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMetricCard(
                      '920 Meters',
                      'Avenue Plantation',
                      Icons.park_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Environmental Best Practices List
              const Text(
                'Environmental Best Practices Highlights',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.4),
                  ),
                ),
                child: Column(
                  children: _keyPractices.map((practice) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 6, right: 10),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: JSSColors.primaryMaroon,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              practice,
                              style: const TextStyle(
                                fontSize: 13,
                                color: JSSColors.textDark,
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Green Initiatives Subsections',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 12),

              // Expandable Accordion Subsections (ATAL FDP Tile Pattern)
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _sections.length,
                itemBuilder: (context, index) {
                  final section = _sections[index];
                  final isExpanded = _expandedIndices.contains(index);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.65),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            onTap: () => _toggleExpansion(index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 15,
                              ),
                              decoration: const BoxDecoration(
                                color: JSSColors.primaryMaroon,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    section.icon,
                                    color: JSSColors.goldenAccent,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      section.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.4,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    isExpanded
                                        ? Icons.remove_rounded
                                        : Icons.add_rounded,
                                    color: JSSColors.goldenAccent,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          AnimatedCrossFade(
                            firstChild: const SizedBox.shrink(),
                            secondChild: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              color: Colors.white,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (section.imageAsset != null) ...[
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        section.imageAsset!,
                                        height: 140,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                  Text(
                                    section.content,
                                    style: const TextStyle(
                                      color: JSSColors.textDark,
                                      fontSize: 13.5,
                                      height: 1.55,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.justify,
                                  ),
                                ],
                              ),
                            ),
                            crossFadeState: isExpanded
                                ? CrossFadeState.showSecond
                                : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 220),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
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
      child: Column(
        children: [
          Icon(icon, color: JSSColors.primaryMaroon, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: JSSColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
