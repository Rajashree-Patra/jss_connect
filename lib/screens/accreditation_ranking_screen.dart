import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class RankingItem {
  final String title;
  final String category;
  final IconData icon;
  final String description;
  final List<Map<String, String>> links; // title & url
  final String? badgeImage;

  const RankingItem({
    required this.title,
    required this.category,
    required this.icon,
    required this.description,
    required this.links,
    this.badgeImage,
  });
}

class AccreditationRankingScreen extends StatefulWidget {
  const AccreditationRankingScreen({super.key});

  @override
  State<AccreditationRankingScreen> createState() => _AccreditationRankingScreenState();
}

class _AccreditationRankingScreenState extends State<AccreditationRankingScreen> {
  final Set<int> _expandedIndices = {0, 1, 2, 3}; // Expand top items by default

  static const List<RankingItem> _items = [
    RankingItem(
      title: 'NAAC ACCREDITATION - A+ GRADE',
      category: 'Institutional Accreditation',
      icon: Icons.stars_rounded,
      badgeImage: 'assets/images/naac.jpg',
      description:
          'JSSATEB has been accredited with a prestigious A+ Grade by the National Assessment and Accreditation Council (NAAC) in 2022.',
      links: [
        {
          'title': '📜 NAAC A+ Certificate (PDF)',
          'url': 'assets/pdf/NAAC-CERTIFICATE-JSSATEB.pdf',
        },
        {
          'title': '📑 Self Study Report (SSR 2016-21)',
          'url': 'assets/pdf/NAAC-SSR.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'GREEN RANKING : TITANIUM & DIAMOND',
      category: 'Sustainability & Eco Campus',
      icon: Icons.eco_rounded,
      description:
          'Recognized for outstanding sustainability, eco-friendly campus initiatives, and environmental protection policy with Titanium and Diamond ratings.',
      links: [
        {
          'title': '🌍 Green Ranking Certificate (PDF)',
          'url': 'assets/pdf/Green Ranking Certificate.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'JSSATEB NBA ACCREDITATION REPORTS',
      category: 'Program Accreditation',
      icon: Icons.workspace_premium_rounded,
      description:
          'National Board of Accreditation (NBA) reports for undergraduate engineering disciplines.',
      links: [
        {
          'title': '📜 NBA Results Report (Jan 2024)',
          'url': 'assets/pdf/NBA Results Report_Jan 2024.pdf',
        },
        {
          'title': '📜 Accreditation 2023 - EIE',
          'url': 'assets/pdf/Accreditation-2023-EIE.pdf',
        },
        {
          'title': '📜 Accreditation 5 Programs (2020-2023)',
          'url': 'assets/pdf/Accreditation-5-prgms.pdf',
        },
        {
          'title': '📜 Accreditation 5 Programs (2017-2020)',
          'url': 'assets/pdf/Accreditation-5-prgms-17-20.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'NIRF DATA (NATIONAL INSTITUTIONAL RANKING)',
      category: 'Ministry of Education, Govt. of India',
      icon: Icons.assessment_rounded,
      badgeImage: 'assets/images/nirf.jpg',
      description:
          'Official National Institutional Ranking Framework (NIRF) data submissions to the Ministry of Education.',
      links: [
        {
          'title': '📊 NIRF 2022 Data (PDF)',
          'url': 'assets/pdf/NIRF_Details_JSS ACADEMY OF TECHNICAL EDUCATION_Bengaluru_2022.pdf',
        },
        {
          'title': '📊 NIRF 2021 Data (PDF)',
          'url': 'assets/pdf/2021-DATA.pdf',
        },
        {
          'title': '📊 NIRF 2020 Data (PDF)',
          'url': 'assets/pdf/2020-DATA.pdf',
        },
        {
          'title': '📊 NIRF 2019 Data (PDF)',
          'url': 'assets/pdf/2019-DATA.pdf',
        },
        {
          'title': '📊 NIRF 2018 Data (PDF)',
          'url': 'assets/pdf/2018-DATA.pdf',
        },
        {
          'title': '📊 NIRF 2017 Data (PDF)',
          'url': 'assets/pdf/2017-DATA.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'QS I-GAUGE CERTIFICATE',
      category: 'International Rating',
      icon: Icons.verified_user_rounded,
      description:
          'Certified by QS I-GAUGE Indian University Rating System for institutional academic excellence.',
      links: [
        {
          'title': '📜 QS I-GAUGE Certificate Download (PDF)',
          'url': 'assets/pdf/QS I-Gauge - JSSATEB - Certificate.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'TIMES ENGINEERING RANKING',
      category: 'National Survey Ranking',
      icon: Icons.emoji_events_rounded,
      badgeImage: 'assets/images/JSSATEB-Times-Ranking.jpg',
      description:
          'Ranked 62nd nationwide in the Times Engineering Institute Ranking Survey for engineering excellence.',
      links: [
        {
          'title': '🏆 Times Engineering Survey Details (PDF)',
          'url': 'assets/pdf/VTU-Affiliation-2024-25.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'CAREERS360 RATING',
      category: 'Academic Rating',
      icon: Icons.thumb_up_alt_rounded,
      description:
          'Awarded AAA+ Rating by Careers360 in 2020 and 2019 among top engineering institutions.',
      links: [
        {
          'title': '🏅 Careers360 Rating 2020 (AAA+)',
          'url': 'assets/pdf/career360DVA.pdf',
        },
        {
          'title': '🏅 Careers360 Rating 2019 (AAA+)',
          'url': 'assets/pdf/career360DVA (1).pdf',
        },
      ],
    ),
    RankingItem(
      title: 'ARIIA RANKING - PERFORMER',
      category: 'Ministry of Education Innovation Cell',
      icon: Icons.lightbulb_rounded,
      badgeImage: 'assets/images/Ariia.jpg',
      description:
          'Recognized as "Performer" band in the Atal Ranking of Institutions on Innovation Achievements (ARIIA 2021).',
      links: [
        {
          'title': '🚀 ARIIA 2021 Certificate (View Certificate)',
          'url': 'assets/images/Ariia.jpg',
        },
      ],
    ),
    RankingItem(
      title: 'CHRONICLE ENGINEERING SURVEY 2023',
      category: 'Media Ranking',
      icon: Icons.article_rounded,
      badgeImage: 'assets/images/chronicle.jpg',
      description:
          'Recognized among top engineering institutions in the Chronicle Engineering Survey 2023.',
      links: [
        {
          'title': '🏅 Survey 2023 (View Image)',
          'url': 'assets/images/chronicle.jpg',
        },
        {
          'title': '📑 Chronicle Survey 2023 Report (PDF)',
          'url': 'assets/pdf/FDP_brochure.pdf',
        },
      ],
    ),
    RankingItem(
      title: 'UGC RECOGNITION - SECTION 2(F)',
      category: 'Statutory Recognition',
      icon: Icons.approval_rounded,
      description:
          'Recognized under Section 2(f) of the University Grants Commission (UGC) Act, 1956, New Delhi.',
      links: [
        {
          'title': '📜 UGC Section 2(f) Certificate (PDF)',
          'url': 'assets/pdf/2f-institute.pdf',
        },
      ],
    ),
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

  void _openPdf(BuildContext context, String title, String pdfUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: title,
          pdfUrl: pdfUrl,
        ),
      ),
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final uri = Uri.tryParse(urlString);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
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
          'Accreditation & Ranking',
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
              // Header Title
              const Center(
                child: Text(
                  'ACCREDITATION & RANKINGS',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'NAAC A+, NBA Accredited, NIRF Data & National Survey Rankings',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Overview Hero Badge Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(14),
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
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildBadge('assets/images/naac.jpg', 'NAAC A+'),
                        _buildBadge('assets/images/nirf.jpg', 'NIRF'),
                        _buildBadge('assets/images/JSSATEB-Times-Ranking.jpg', 'Times 62nd'),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'JSS Academy of Technical Education, Bengaluru is committed to quality education and institutional transparency. All accreditation reports, NIRF data, UGC recognitions, and green ranking certificates are published for public verification.',
                      style: TextStyle(
                        fontSize: 13,
                        color: JSSColors.textDark,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // Expandable Accordion List (ATAL FDP Tile Pattern)
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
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
                                    item.icon,
                                    color: JSSColors.goldenAccent,
                                    size: 22,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.3,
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
                                  if (item.badgeImage != null) ...[
                                    GestureDetector(
                                      onTap: () => _showImagePreviewDialog(context, item.badgeImage!),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                              color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                                            ),
                                          ),
                                          child: Image.asset(
                                            item.badgeImage!,
                                            width: double.infinity,
                                            height: 180,
                                            fit: BoxFit.contain,
                                            errorBuilder: (context, error, stackTrace) =>
                                                const SizedBox.shrink(),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                  Text(
                                    item.description,
                                    style: const TextStyle(
                                      color: JSSColors.textDark,
                                      fontSize: 13,
                                      height: 1.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  ...item.links.map(
                                    (link) {
                                      final url = link['url']!;
                                      final isImage = url.endsWith('.jpg') ||
                                          url.endsWith('.jpeg') ||
                                          url.endsWith('.png');
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 8),
                                        child: ElevatedButton.icon(
                                          onPressed: () {
                                            if (isImage) {
                                              _showImagePreviewDialog(context, url);
                                            } else {
                                              _openPdf(context, link['title']!, url);
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            foregroundColor: JSSColors.primaryMaroon,
                                            elevation: 1,
                                            side: BorderSide(
                                              color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                          icon: Icon(
                                            isImage
                                                ? Icons.image_rounded
                                                : Icons.picture_as_pdf_rounded,
                                            size: 18,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                          label: Text(
                                            link['title']!,
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.bold,
                                              color: JSSColors.primaryMaroon,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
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

  Widget _buildBadge(String assetPath, String label) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: JSSColors.goldenAccent.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Image.asset(
            assetPath,
            height: 40,
            width: 55,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.star_rounded,
              color: JSSColors.primaryMaroon,
              size: 28,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
            ),
          ),
        ],
      ),
    );
  }
}
