import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class MediaCoverageScreen extends StatelessWidget {
  final List<String> imagePaths;

  const MediaCoverageScreen({
    super.key,
    this.imagePaths = const [],
  });

  void _showFullImage(BuildContext context, String imagePath, int index) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            InteractiveViewer(
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.newspaper_rounded, color: JSSColors.goldenAccent, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          'Media Image #${index + 1}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final paragraphs = [
      'Industry, Academia come together to launch course in Applied Embedded System Design at JSSATE, Bangalore, 26 Sep 2008 -- In an industry-academia tie-up, city-based JSS Academy of Technical Education (JSSATE), a premier institution under the umbrella of JSS Mahavidyapeetha of Mysore, today launched a new Engineering course, an elective in \'Applied Embedded System Design\', specifically aimed at the needs of the hi-tech semiconductor industry.',
      'JSSATE has introduced this programme in association with a consortium of hi-tech industry majors like Philips Innovation Centre (PIC), ARM, NXP Semiconductors, Electro Systems Associates and Tata Consultancy Services.',
      'The elective on Applied Embedded System Design would be offered to the students studying in Electronics stream in the seventh semester. It specifically addresses the needs of the Industry and help qualified students assimilate quickly into the industry, JSSATE Principal A A N Murthy said.',
      'The five semiconductor majors have come forward to help develop and implement the curriculum and also contributed towards setting up of a specialized lab which was inaugurated by PIC Chief Executive Officer Allexius Collete.',
      'The proposal which was submitted to Visveswaraya Technological University, of which JSSATE is an affiliate, had approved.',
      'Speaking after inaugurating the course, Mr Collete said it was important that colleges help give industry training to its students as they progress in their course and a faculty which had a better view of the industries\' requirement. The new programme at JSSATE was in the right direction and it was a win-win situation for both academia and the industry.',
      '"We hope this course would become popular so that other institutions would make use it. This is an open source model and any other institution willing to adopt it would be welcome," he said.',
      'PIC has taken up similar collaboration with Mysore based Jayachamarajendra College of Engineering and it had proved a good success, he said.',
      'On industry\'s constant concern over the employability factor of engineering graduates which remained low, Mr Collete said it should be a two way initiative and both the academia and the industry should travel the distance to help students achieve a better level of industry-readiness. "There has been lot of chances made in the curriculum in Indian universities and the technological appetite is on the rise. This is a good development," he said.',
      'Mr Regu Ayyaswamy, TCS Vice President and Global Head, Engineering and Industrial services, said his company\'s programme \'Sangam\' on similar lines of today\'s event had helped TCS send its professionals to nearly 50 engineering colleges to train both the faculty and students. "Industry and Academia are vital partners in ushering technological development and TCS is happy to associate in this Applied Embedded System, Design programme.',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Media Coverage',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'MEDIA COVERAGE',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: JSSColors.primaryMaroon,
                        letterSpacing: 0.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'EDUCATION-KARNATAKA-EMBEDDED SYSTEM',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 12),
                  ...paragraphs.map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          p,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: JSSColors.textDark,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      )),
                  const SizedBox(height: 16),
                  Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                  const SizedBox(height: 16),
                  const Text(
                    'Media Gallery & Newspaper Clippings',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: JSSColors.primaryMaroon,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap any image to enlarge and view full size.',
                    style: TextStyle(
                      fontSize: 12,
                      color: JSSColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 17 Newspaper Clippings / Pictures Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.3,
                    ),
                    itemCount: imagePaths.isNotEmpty ? imagePaths.length : 17,
                    itemBuilder: (context, index) {
                      final path = imagePaths.isNotEmpty
                          ? imagePaths[index]
                          : 'assets/images/media_${index + 1}.jpg';
                      return InkWell(
                        onTap: () => _showFullImage(context, path, index),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                path,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: JSSColors.primaryMaroon.withValues(alpha: 0.08),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.newspaper_rounded,
                                          color: JSSColors.primaryMaroon,
                                          size: 28,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Clipping #${index + 1}',
                                          style: const TextStyle(
                                            color: JSSColors.primaryMaroon,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              Positioned(
                                bottom: 6,
                                right: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.zoom_in_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
