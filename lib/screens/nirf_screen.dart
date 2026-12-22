import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class NirfSubDoc {
  final String title;
  final String pdfUrl;

  const NirfSubDoc({
    required this.title,
    required this.pdfUrl,
  });
}

class NirfOption {
  final String year;
  final String title;
  final String subtitle;
  final String? pdfUrl;
  final List<NirfSubDoc>? subDocs;

  const NirfOption({
    required this.year,
    required this.title,
    required this.subtitle,
    this.pdfUrl,
    this.subDocs,
  });
}

class NirfScreen extends StatefulWidget {
  const NirfScreen({super.key});

  @override
  State<NirfScreen> createState() => _NirfScreenState();
}

class _NirfScreenState extends State<NirfScreen> {
  final Set<String> _expandedYears = {'2025'};

  static const List<NirfOption> _options = [
    NirfOption(
      year: '2026',
      title: 'NIRF 2026 Data',
      subtitle: '2026-Engineering Ranking Submission',
      pdfUrl: 'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20260227-NIRF.pdf',
    ),
    NirfOption(
      year: '2025',
      title: 'NIRF 2025 Data',
      subtitle: '2025 Engineering, SDG & Innovation Reports (3 Documents)',
      subDocs: [
        NirfSubDoc(
          title: '2025-Engineering',
          pdfUrl: 'assets/pdf/Enginering_overall 2025.pdf',
        ),
        NirfSubDoc(
          title: '2025-SDG',
          pdfUrl: 'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20250118-SDG.pdf',
        ),
        NirfSubDoc(
          title: '2025-Innovation',
          pdfUrl: 'assets/pdf/JSS ACADEMY OF TECHNICAL EDUCATION20250130-Innovation.pdf',
        ),
      ],
    ),
    NirfOption(
      year: '2024',
      title: 'NIRF 2024 Data',
      subtitle: '2024 Engineering & Institutional Data Report',
      pdfUrl: 'assets/pdf/NIRF-JSS-ACADEMY-OF-TECHNICAL-EDUCATION-2024.pdf',
    ),
    NirfOption(
      year: '2023',
      title: 'NIRF 2023 Data',
      subtitle: '2023 Institutional Submission Data',
      pdfUrl: 'assets/pdf/NIRF-JSS-ACADEMY OF-TECHNICAL EDUCATION-2023.pdf',
    ),
    NirfOption(
      year: '2022',
      title: 'NIRF 2022 Data',
      subtitle: '2022 Overall Engineering Data Submission',
      pdfUrl: 'assets/pdf/NIRF_Details_JSS ACADEMY OF TECHNICAL EDUCATION_Bengaluru_2022 (1).pdf',
    ),
    NirfOption(
      year: '2021',
      title: 'NIRF 2021 Data',
      subtitle: '2021 Engineering Ranking Data Report',
      pdfUrl: 'assets/pdf/2021-DATA (1).pdf',
    ),
    NirfOption(
      year: '2020',
      title: 'NIRF 2020 Data',
      subtitle: '2020 Institutional Data Report',
      pdfUrl: 'assets/pdf/2020-DATA (1).pdf',
    ),
    NirfOption(
      year: '2019',
      title: 'NIRF 2019 Data',
      subtitle: '2019 Institutional Data Report',
      pdfUrl: 'assets/pdf/2019-DATA (1).pdf',
    ),
    NirfOption(
      year: '2018',
      title: 'NIRF 2018 Data',
      subtitle: '2018 Institutional Data Report',
      pdfUrl: 'assets/pdf/2018-DATA (1).pdf',
    ),
    NirfOption(
      year: '2017',
      title: 'NIRF 2017 Data',
      subtitle: '2017 Institutional Data Report',
      pdfUrl: 'assets/pdf/2017-DATA (1).pdf',
    ),
  ];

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

  void _toggleExpansion(String year) {
    setState(() {
      if (_expandedYears.contains(year)) {
        _expandedYears.remove(year);
      } else {
        _expandedYears.add(year);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JSSColors.background,
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'NIRF Ranking Data',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Title
                const Center(
                  child: Text(
                    'NATIONAL INSTITUTIONAL RANKING FRAMEWORK (NIRF)',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Ministry of Education (MoE), Govt. of India • Institutional Data Submissions',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 18),

                // NIRF Info Overview Card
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
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.military_tech_rounded,
                            color: JSSColors.primaryMaroon,
                            size: 24,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'About NIRF Ranking',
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
                        'The National Institutional Ranking Framework (NIRF) was approved by the MHRD (now Ministry of Education) and launched in 2015. This framework outlines a methodology to rank institutions across the country based on core parameters: Teaching, Learning & Resources (TLR), Research and Professional Practice (RPP), Graduation Outcomes (GO), Outreach and Inclusivity (OI), and Perception (PR). Below are the year-wise data submissions for JSSATEB.',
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

                const SizedBox(height: 20),

                const Text(
                  'Year-Wise NIRF Data Submissions',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 12),

                // 10 Maroon Option Cards
                ..._options.map((option) {
                  if (option.subDocs != null && option.subDocs!.isNotEmpty) {
                    final isExpanded = _expandedYears.contains(option.year);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.8),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(9),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () => _toggleExpansion(option.year),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: JSSColors.goldenAccent,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        option.year,
                                        style: const TextStyle(
                                          color: JSSColors.primaryMaroon,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            option.title,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 0.3,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            option.subtitle,
                                            style: const TextStyle(
                                              color: JSSColors.goldenAccent,
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(
                                      isExpanded
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.keyboard_arrow_down_rounded,
                                      color: JSSColors.goldenAccent,
                                      size: 24,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (isExpanded)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                                color: JSSColors.primaryMaroon,
                                child: Column(
                                  children: option.subDocs!.map((sub) {
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: ElevatedButton.icon(
                                        onPressed: () => _openPdf(context, sub.title, sub.pdfUrl),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: JSSColors.primaryMaroon,
                                          elevation: 1,
                                          minimumSize: const Size(double.infinity, 42),
                                          alignment: Alignment.centerLeft,
                                          padding: const EdgeInsets.symmetric(horizontal: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.picture_as_pdf_rounded,
                                          color: JSSColors.primaryMaroon,
                                          size: 18,
                                        ),
                                        label: Text(
                                          sub.title,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _openPdf(context, option.title, option.pdfUrl!),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: JSSColors.goldenAccent.withValues(alpha: 0.8),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                decoration: BoxDecoration(
                                  color: JSSColors.goldenAccent,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  option.year,
                                  style: const TextStyle(
                                    color: JSSColors.primaryMaroon,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      option.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      option.subtitle,
                                      style: const TextStyle(
                                        color: JSSColors.goldenAccent,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: JSSColors.goldenAccent,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
