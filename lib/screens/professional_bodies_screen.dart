import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class ProfessionalBodyInfo {
  final String id;
  final String name;
  final String code;
  final String department;
  final String description;
  final List<String> objectives;
  final List<String> activities;
  final List<String> benefits;
  final List<Map<String, String>> representatives;
  final List<Map<String, String>> pdfResources;

  const ProfessionalBodyInfo({
    required this.id,
    required this.name,
    required this.code,
    required this.department,
    required this.description,
    required this.objectives,
    required this.activities,
    required this.benefits,
    required this.representatives,
    required this.pdfResources,
  });
}

class ProfessionalBodiesScreen extends StatelessWidget {
  const ProfessionalBodiesScreen({super.key});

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

  void _openDetailModal(BuildContext context, ProfessionalBodyInfo body) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.90,
        decoration: BoxDecoration(
          color: JSSColors.background,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: JSSGeometricBackground(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        body.name,
                        style: const TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(color: JSSColors.goldenAccent, width: 1.2),
                      ),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: JSSColors.primaryMaroon, size: 20),
                        tooltip: 'Close',
                        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: JSSColors.goldenAccent, height: 1),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.info_outline_rounded, color: JSSColors.primaryMaroon, size: 20),
                                SizedBox(width: 8),
                                Text('About Chapter', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(body.code, style: const TextStyle(color: JSSColors.textMuted, fontWeight: FontWeight.w800, fontSize: 12.5)),
                            const SizedBox(height: 4),
                            Text('Department: ${body.department}', style: const TextStyle(color: JSSColors.textMuted, fontWeight: FontWeight.bold, fontSize: 11.5)),
                            const SizedBox(height: 10),
                            Text(body.description, style: const TextStyle(color: JSSColors.textDark, fontSize: 13, height: 1.5, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildAccordionSection(title: 'Objectives', icon: Icons.flag_rounded, items: body.objectives),
                      const SizedBox(height: 14),
                      if (body.id == 'qcfi') ...[
                        _buildQcfiEventTable(),
                      ] else if (body.id == 'ici') ...[
                        _buildIciEventTable(),
                      ] else if (body.id == 'acce') ...[
                        _buildAcceEventTable(),
                      ] else if (body.id == 'iiie') ...[
                        _buildIiieEventTable(),
                      ] else if (body.id == 'isoi') ...[
                        _buildIsoiEventTable(),
                      ] else if (body.id == 'iste') ...[
                        _buildIsteEventTable(),
                      ] else if (body.id == 'fpsi') ...[
                        _buildFpsiEventTable(),
                      ] else ...[
                        _buildAccordionSection(title: 'Events & Activities Conducted', icon: Icons.event_available_rounded, items: body.activities),
                      ],
                      const SizedBox(height: 14),
                      _buildAccordionSection(title: 'Benefits', icon: Icons.star_rounded, items: body.benefits),
                      if (body.representatives.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.person_pin_rounded, color: JSSColors.primaryMaroon, size: 20),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Chapter Representatives & Faculty Coordinators',
                                      style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...body.representatives.map((rep) => Container(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFAF8F3),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          rep['name']!,
                                          style: const TextStyle(
                                            color: JSSColors.primaryMaroon,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          '${rep['role']} • Dept: ${rep['dept']}',
                                          style: const TextStyle(
                                            color: JSSColors.textMuted,
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      if (body.pdfResources.isNotEmpty) ...[
                        const Text(
                          'Downloadable Reports & Event PDFs',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...body.pdfResources.map((pdf) => Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ElevatedButton.icon(
                                onPressed: () => _openPdf(context, pdf['title']!, pdf['url']!),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: JSSColors.primaryMaroon,
                                  foregroundColor: Colors.white,
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                                icon: const Icon(Icons.picture_as_pdf, color: Colors.redAccent, size: 20),
                                label: Text(pdf['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              ),
                            )),
                      ],
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQcfiEventTable() {
    final List<Map<String, String>> qcfiEvents = [
      {'no': '1', 'name': 'National Conference on Emerging Trends in Engineering Management (NCETEM) - 2018', 'date': '12/12/2018'},
      {'no': '2', 'name': 'Invited talk on “Quality Concepts in Industries” by Mr A.L. Kishen, Honorary Vice Chairman, QCFI, Bengaluru Chapter', 'date': '02/05/2017'},
      {'no': '3', 'name': 'QCFI Student Chapter Inauguration', 'date': '2016-2017'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...qcfiEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildIciEventTable() {
    final List<Map<String, String>> iciEvents = [
      {'no': '1', 'name': 'International webinar on topic “Smart and Sustainable Cities in India (Issues and Challenges)”', 'date': '19/09/2020'},
      {'no': '2', 'name': 'One-day state-level inter college model making competition - KAUSHALYA - 2017', 'date': '03/05/2017'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...iciEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildAcceEventTable() {
    final List<Map<String, String>> acceEvents = [
      {'no': '1', 'name': 'One-day webinar on “Green Campus”', 'date': '29/01/2021'},
      {'no': '2', 'name': 'One - Week Online FDP On “Image and Signal Processing”', 'date': '4th to 8th January 2021'},
      {'no': '3', 'name': 'Webinar on “Writing a Research Article – Vital tips for beginners”', 'date': '19/08/2020'},
      {'no': '4', 'name': 'Webinar on topic “Green campus and Green buildings”', 'date': '25/07/2020'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...acceEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildIiieEventTable() {
    final List<Map<String, String>> iiieEvents = [
      {'no': '1', 'name': 'Two Day National Conference on “Emerging Trends in Engineering Management” (ETEM – 2016)', 'date': '04-05-2016 and 05-05-2016'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...iiieEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildIsoiEventTable() {
    final List<Map<String, String>> isoiEvents = [
      {'no': '1', 'name': 'Webinar on "Building AI on ARM Cortex Devices for IoT Applications"', 'resource': 'Mr. Rohit Prajapathi, CTO, Digitoad Technologies', 'date': '21.12.20'},
      {'no': '2', 'name': 'Webinar on “The Most Valuable Resource in the World is Data!”', 'resource': 'Mr. Lokesh Banagir, Digital Transformation Leader, Senior IT Professional, Bengaluru', 'date': '25.09.20'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'Academic Year 2020 – 2021',
              style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 12.5),
            ),
          ),
          const SizedBox(height: 8),
          ...isoiEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Resource Person: ${ev['resource']}',
                      style: const TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.3, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildFpsiEventTable() {
    final List<Map<String, String>> fpsiEvents = [
      {'no': '1', 'name': 'Industrial Visit', 'resource': 'Walvoil, Electronic City Bangalore and Hydax, Electronic City, Bengaluru', 'date': '03/05/2019'},
      {'no': '2', 'name': 'Technical talk', 'resource': 'Dr. Prasanna Kumar, Advisor FPSI and Former President FPSI', 'date': '28/02/2019'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...fpsiEvents.map((ev) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F3),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      ev['name']!,
                      style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Resource Person: ${ev['resource']}',
                      style: const TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.3, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildIsteEventTable() {
    final Map<String, List<Map<String, String>>> isteData = {
      'Academic Year 2019 – 2020': [
        {'no': '1', 'name': 'Webinar on “The world of Circuit Simulation”', 'resource': 'Dr. Pramod K B Rangaiah, Researcher, Dept. of Eng. Sciences, Uppsala Universitet, Sweden.', 'date': '04/07/2020'},
        {'no': '2', 'name': 'Webinar on “Embedded Skill Development”', 'resource': 'Mr. Javad Baig D, Embedded Engineer, Edgate Technologies Pvt Ltd, Bengaluru.', 'date': '02/07/2020'},
        {'no': '3', 'name': 'Webinar on “VLSI Standard Cell Design”', 'resource': 'Mr. Gadila Prashanth Reddy, Functional Safety Engineer, Intel Technology, Bengaluru.', 'date': '01/02/2020'},
        {'no': '4', 'name': 'Webinar on “Geo-Spatial Technology applications”', 'resource': 'Dr. S Rama Subramoniam, Scientist, Regional Remote Sensing Center-South, NRSC, ISRO, Bengaluru.', 'date': '03/06/2020'},
        {'no': '5', 'name': 'Webinar on “E-Mobility Roadmap”', 'resource': 'Mr. P. Arjun Raj, Technical committee member in imperial society of innovative Engineers.', 'date': '13/06/2020'},
        {'no': '6', 'name': 'Webinar on “Data Science Innovations”', 'resource': 'Mr. Chetan Shetty, Lead Data Scientist, HCL Technologies & Mrs. Sowmya B J, Assistant Professor, MSRIT.', 'date': '13/06/2020'},
        {'no': '7', 'name': 'Webinar on “Internet Of Things”', 'resource': 'Mr. Mohan H M, Educational Technical Evangelist / Researcher.', 'date': '12/06/2020'},
        {'no': '8', 'name': 'Webinar on “5G Technologies”', 'resource': 'Mr. Pramod Naik & Mr. Parameshwara Naik L, Directors, Agimus Technologies Pvt. Ltd., Bengaluru.', 'date': '11/06/2020'},
        {'no': '9', 'name': 'Webinar “IPR and Patent Filing”', 'resource': 'Dr. Dinesh K Anvekar, Professor & Director of ECE R&D, Sapthagiri College of Engineering, Bengaluru.', 'date': '10/06/2020'},
        {'no': '10', 'name': 'Technical Seminar on “Employability & Integrated Skill Development Program”', 'resource': 'Mr. Nandakumar, MD, Sadhana Engineering and Business Consultancies, Bengaluru.', 'date': '20/02/2020'},
        {'no': '11', 'name': 'Technical Seminar on “IC Fabrication-Process & Material”', 'resource': 'Dr. S B Bhanu Prashanth, Professor, Dept. of Medical Electronics, BMSCE, Bengaluru.', 'date': '08/11/2019'},
        {'no': '12', 'name': 'Technical Seminar on “Types of Industry and Job Market for Engineers”', 'resource': 'Mr. Pradeep Kumar B K, Technical Manager, Netta Tech., Bengaluru.', 'date': '22/10/2019'},
        {'no': '13', 'name': 'Technical Seminar on “Bridge the gap between Institution and Industry by providing insights of Instrumentation & Control Systems”', 'resource': 'Mr. Srinivas & Mr. Aswath Narayan Bhargava, Director, Saadhana Engg. & Business Consulting Services.', 'date': '11/10/2019'},
        {'no': '14', 'name': 'Technical Seminar on “Entrepreneur is Born or Made”', 'resource': 'Dr. M. S. Rangaraju, Prof. & Head, Dept. of MBA, JSSATE, Bengaluru.', 'date': '27/09/2019'},
        {'no': '15', 'name': 'Technical Seminar on “Entrepreneur is Born or Made”', 'resource': 'Dr. K. Rajanna, Hon. Prof., Dept. of Instrumentation & Applied Physics IISc., Bengaluru.', 'date': '25/09/2019'},
      ],
      'Academic Year 2018 – 2019': [
        {'no': '1', 'name': 'Technical Seminar on “Industrial and process Automation solution, PLC, SCADA and HMI”', 'resource': 'Mr. Venugopal, Senior Manager, Venjay Institute of Automation.', 'date': '09/04/2019'},
        {'no': '2', 'name': 'Technical Seminar on “MATLAB/Simulink modern tool for Project Based Learning of Power Electronics Circuits”', 'resource': 'Dr. B.G. Shivaleelavathi, Professor, JSS Academy of Technical Education, Bengaluru.', 'date': '01/04/2019'},
        {'no': '3', 'name': 'Technical Seminar on “LabVIEW and its Applications in Core Engineering”', 'resource': 'Mr. Sunil Kumar V, Managing Director, VI Solutions, Bengaluru.', 'date': '22/03/2019'},
        {'no': '4', 'name': 'Technical Seminar on “Introduction to workshop and internship on IOT and Embedded Systems”', 'resource': 'Mr. Manoj Kumar and team, Sr. Application Engineer, Digital Shark Technology PVT Ltd., Bengaluru.', 'date': '18/03/2019'},
        {'no': '5', 'name': 'Technical Seminar on “Dive into World of Embedded and Software”', 'resource': 'Mr. Prashanth Kumar T L and Mr. Janardhan, Engineers from Bidmas Pvt. Ltd.', 'date': '16/03/2019'},
        {'no': '6', 'name': 'Technical Seminar on “Awareness of GATE and invitation for National Engineering Challenge-1”', 'resource': 'Mr. Sanjeev Kumar and team, The GATE Academy PVT Ltd., Bengaluru.', 'date': '14/02/2019'},
      ],
      'Academic Year 2017 – 2018': [
        {'no': '1', 'name': 'Technical Seminar on “Embedded Systems and their advancement”', 'resource': 'Mr. Siddesh, CTO, Openapps, Bengaluru.', 'date': '10/03/2018'},
        {'no': '2', 'name': 'Seminar on “Strategies to prepare for Civil Services Examinations”', 'resource': 'Ms. Savitri Krishnamurthy, Chief IAS Mentor, Clenten IAS, Bengaluru.', 'date': '17/02/2018'},
        {'no': '3', 'name': 'Technical seminar on “Power systems using Power Electronic Devices”', 'resource': 'Dr. H.V. Manjunath, Professor, Dept. of ECE, DSCE, Bengaluru.', 'date': '07/11/2017'},
        {'no': '4', 'name': 'Technical seminar on “Emerging Trends in Process Automation”', 'resource': 'Mr. Vinay Raj, Training Manager, YOKOGAWA India Ltd., Bengaluru.', 'date': '14/10/2017'},
      ],
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              SizedBox(width: 8),
              Text('Events & Activities Conducted', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...isteData.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    entry.key,
                    style: const TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.w900, fontSize: 12.5),
                  ),
                ),
                ...entry.value.map((ev) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF8F3),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text('Sl. ${ev['no']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text('Date: ${ev['date']}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10.5)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ev['name']!,
                            style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Resource Person: ${ev['resource']}',
                            style: const TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.3, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    )),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAccordionSection({required String title, required IconData icon, required List<String> items}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: JSSColors.primaryMaroon, size: 20),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map((item) {
            final isNumbered = RegExp(r'^\d+\.').hasMatch(item);
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isNumbered)
                    const Text('• ', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<ProfessionalBodyInfo> bodies = [
      ProfessionalBodyInfo(
        id: 'ieee',
        name: 'IEEE',
        code: 'Institute of Electrical and Electronics Engineers',
        department: 'Electronics & Communication Engineering',
        description: '• JSSATEB has an active IEEE student chapter with student members present in the Department of ECE.\n\n'
            '• IEEE and its members inspire a global community to innovate for a better tomorrow through its more than 423,000 members in over 160 countries, highly cited publications, conferences, technology standards, and professional activities.\n\n'
            '• An IEEE Student Branch provides opportunities to meet, learn from fellow student/graduate members, and engage with professional IEEE members locally to build critical skills outside the classroom.',
        objectives: [
          'Join and participate in discussions on various technical interests',
          'Create a group to share and collaborate on projects',
          'Discover IEEE events and activities throughout the world',
        ],
        activities: [
          'Annual IEEE International Conference & Technical Symposia',
          'Hands-on technical workshops on AI, IoT, and Embedded Systems',
          'Coding challenges and hackathons with industry mentors',
        ],
        benefits: [
          'Network with other technology professionals',
          'Establish a professional profile highlighting your accomplishments',
        ],
        representatives: [
          {'role': 'Branch Counselor', 'name': 'Dr. K. N. Sunil', 'dept': 'ECE'},
          {'role': 'Student Chair', 'name': 'IEEE Executive Committee', 'dept': 'ECE'},
        ],
        pdfResources: [
          {'title': 'IEEE Events Conducted & Annual Report (PDF)', 'url': 'assets/pdf/ieee_events_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'csi',
        name: 'CSI',
        code: 'Computer Society of India (CSI)',
        department: 'Computer Science & Engineering & Information Science',
        description: '• JSS Academy of Technical Education, Bengaluru (JSSATEB) is an Institutional Member (Membership Number I00573) of the Computer Society of India (CSI).\n\n'
            '• Founded in 1965 with a handful of IT enthusiasts, CSI is today the largest and most professionally managed association of IT professionals in India with 100,000+ members, 511 student branches, and 72 locations.\n\n'
            '• JSSATEB-CSI has been an Institutional Member since 2010 with members from the Department of CSE and ISE.\n\n'
            '• The Student Chapter was inaugurated by Dr. Prakash S. (Chairman, CSI Bangalore Chapter) and Dr. Sateesh Kannegala on 27th April 2016 with 75 initial student members.',
        objectives: [
          'Join Special Interest Group (SIG) for research, promotion, and dissemination activities for selected domains, both established and emerging.',
          'Opportunity to deliver guest lectures in educational institutes associated with CSI across India.',
          'Opportunity for students to interact with Industry professionals and chalk out a career path.',
          'Opportunity for students to participate in CSI-Conducted Events across India and interact & share knowledge.',
          'Opportunity for students to publish papers in CSI Communications, CSI Journal of Computing and CSI Adhyayan.',
        ],
        activities: [],
        benefits: [
          'To be a part of the distinguished fraternity of famous IT industry leaders, brilliant scientists and dedicated academicians through Networking.',
          'Appreciation letter / certificate for performance excellence.',
          'Industry recognized CSI certification opportunities.',
          'Technology updates through Conferences, Seminars, Tutorials & workshop at discounted rates.',
          'A forum for activities like Paper Presentations, Quiz, Competitions and Exhibitions.',
          'CSI Minor Research project funding up to Rs. 50000/-.',
        ],
        representatives: [
          {'role': 'Institution Coordinator', 'name': 'Dr. Naveen N.C', 'dept': 'CSE (Professor & HOD)'},
          {'role': 'Institution Coordinator', 'name': 'Dr. Dayananda P', 'dept': 'ISE (Professor)'},
          {'role': 'Student Branch Coordinator', 'name': 'Dr. Sneha Y.S', 'dept': 'CSE (Associate Professor)'},
          {'role': 'Student-Representative', 'name': 'Ms. Greeta Pearl', 'dept': 'CSE (3rd Year)'},
        ],
        pdfResources: [
          {'title': 'CSI Events Conducted (PDF)', 'url': 'assets/pdf/csi_events_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'sae',
        name: 'SAE',
        code: 'Society of Automotive Engineers',
        department: 'Mechanical & Automation Engineering',
        description: '• SAE (Society of Automotive Engineers) INDIA mainly focuses on mobility professionals at all levels across our nation from Automobile, Aerospace and off Highway sectors.\n\n'
            '• SAEINDIA has built over these years several flagship events catering to both working professionals and engineering students.\n\n'
            '• Fully supported by OEMs, Tier1, Tier2 Suppliers and Government Institutions in providing technical content for events.',
        objectives: [
          'This SAE forum gives a platform to students, to exhibit their technical skills, design and fabrication skills, presentation skills and communication skills in organizing various events for students in the automobile field.',
        ],
        activities: [
          '1. SAE Range Extended Electric Vehicle (REEV) - Started in April-2018',
          '2. SAE REEV VIRTUAL 2019 - 05/02/2019',
          '3. UNVEILING OF REEV CAR at JSSATEB - 05/02/2020',
          '4. MANOVEGAM 2017 - Developed a GLOW ENGINE AIRCRAFT - 14/04/2017',
          '5. AERO MODELLING WORKSHOP - 19/09/2017',
          '6. FFS INDIA 2017 - 06/10/2017',
          '7. HYBRID TWO-WHEELER CHAMPIONSHIP 2017 - 14/10/2017',
        ],
        benefits: [
          'BAJA SAEINDIA',
          'SUPRA SAEINDIA',
          'A World in Motion (AWIM)',
          'Skill India Program',
          'MANOVEGAM',
          'Electrifying Green Aspiration (EGA)',
          'TIFAN',
          'Efficycle',
          'SAEINDIA Foundation',
          'AERO Design',
          'Tractor Design Competition',
        ],
        representatives: [
          {'role': 'Faculty Coordinator', 'name': 'Dr. Devappa', 'dept': 'ME'},
          {'role': 'Faculty Coordinator', 'name': 'Dr. Sathish Seth', 'dept': 'ECE'},
          {'role': 'Faculty Coordinator', 'name': 'Mr. Prabhushankar M R', 'dept': 'IEM'},
        ],
        pdfResources: [
          {'title': 'SAE Activities & Report (PDF)', 'url': 'assets/pdf/sae_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iif',
        name: 'IIF',
        code: 'Institute of Indian Foundrymen',
        department: 'Mechanical Engineering',
        description: '• The Institute of Indian Foundrymen (IIF) was set up in 1950 to promote education, research, training and development to Indian foundrymen and to serve as a nodal point of reference between customers and suppliers of the Indian foundry industry on a global scale.\n\n'
            '• Headquartered in Kolkata, IIF presently services the entire country through its 26 Chapters under four Regional Offices located at Kolkata, Delhi, Mumbai & Chennai.\n\n'
            '• The IIF is a member of the World Foundrymen Organisation (WFO) and Confederation of Indian Industry (CII).\n\n'
            '• A student of engineering or science from a recognized institute or a technical trainee in foundry can qualify for student membership for a maximum of three years.',
        objectives: [
          'Visit Industries and interact with the industrialists.',
          'Invite experts from industries for guest lectures, technical talks and interaction.',
          'Undergo internship training, which is a part of the curriculum.',
          'Conduct workshops and seminars jointly.',
          'Carry out project work and placement opportunities.',
          'To support foundry related courses in educational institutions.',
          'Attend talks & exhibition organized by IIF at reputed places.',
        ],
        activities: [
          '1. Technical Talk by Dr. Gnanamurthy K (Foundry Industry Consultant, Bengaluru) and Dr. Siddaraju (Chairman, Bengaluru Chapter) on 10/04/2019.',
        ],
        benefits: [
          'The Dept. of ME is engaged in industry-institute interaction through IIF, ensuring students benefit from practical knowledge in latest and advanced technologies, skill development, connecting to industrialists, training, and placement.',
        ],
        representatives: [
          {'role': 'Coordinator', 'name': 'Mr. Srikantamurty', 'dept': 'ME (Assistant Professor)'},
        ],
        pdfResources: [
          {'title': 'IIF Chapter Overview & Events (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iete',
        name: 'IETE',
        code: 'Institution of Electronics and Telecommunication Engineers',
        department: 'Electronics & Communication Engineering',
        description: '• JSSATEB is an Organization Member of The Institution of Electronics and Telecommunication Engineers (IETE).\n\n'
            '• IETE is the national apex body of Professional Engineers devoted to the advancement of Electronics, Telecommunications, IT and allied areas.\n\n'
            '• IETE serves more than 1,25,000 members both individual and industrial organizations through its 63 centers spread all over India including one abroad.\n\n'
            '• The main objective of IETE is to organize conferences, symposia, workshops and brainstorming sessions involving professionals, students, industry and associations for the advancement of Electronics and Telecommunication Engineering, Information Technology, Computer Science and allied subjects.',
        objectives: [
          'To plan and organize technical programmes and activities, such as, special lectures, workshops, seminars, symposia, exhibitions etc. for the benefit of student members on a regular basis.',
          'To provide a common platform for the student members to exchange ideas and information on topics of their interest e.g. curriculum, employment / higher educational opportunities, emerging trends, new development etc.',
          'To facilitate technical visits / practical training / project work / employment, of the student members in R&D laboratories, industries, academic institutions etc.',
          'To encourage team work and the spirit of self-reliance among the student members.',
          'To serve as a focal point at the institution on all aspects of professional development of the student members.',
        ],
        activities: [
          'Technical symposia, special lectures, and hardware workshops organized by IETE Student Forum (ISF).',
        ],
        benefits: [
          'Regular interaction with IETE Centres in the region and support from IETE Corporate members, R&D laboratories, and industries in technical programmes of the Forum.',
          'Improvement in the quality of students pursuing the courses and increase in their employment potential.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Geetha M.', 'dept': 'ECE'},
          {'role': 'Student Convener', 'name': 'ISF Committee', 'dept': 'ECE'},
        ],
        pdfResources: [
          {'title': 'IETE Forum Brochure & Activities (PDF)', 'url': 'assets/pdf/ieee_brochure.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iste',
        name: 'ISTE',
        code: 'Indian Society for Technical Education',
        department: 'Electronics & Instrumentation Engineering',
        description: '• JSSATEB has Indian Society for Technical Education (ISTE) Forum and student members in Department of Electronics & Instrumentation Engineering coordinated by Mrs. Sowmya M S.\n\n'
            '• The ISTE is the leading National Professional non-profit making Society for the Technical Education System in our country with the motto of Career Development of Teachers and Personality Development of Students and overall development of the Technical Education System.\n\n'
            '• It has active membership of more than 128,500 technical teachers, 535,000 student members, more than 2,740 institutional members, 1,414 faculty chapters and 1,505 students chapters at National level and 19 Sections at State Level.',
        objectives: [
          'This Forum provides guidance and training to students to develop better learning skills and personality to exhibit technical skill, presentation skill, communication skill in organising various events for students in the technical field.',
          'Providing quality training programmes to teachers and administrators of technical institutions to update their knowledge and skills in their fields of activity.',
          'To assist and contribute in the production and development of top-quality professional engineers and technicians needed by the industry and other organisations.',
          'Providing guidance and training to students to develop better learning skills and personality.',
        ],
        activities: [],
        benefits: [
          'The students will be eligible to participate in Chapter, Section and National Level Conferences, Workshops and other activities of the students academic interest.',
          'The students get an exposure into the Technical area by having opportunities to meet the experts.',
          'Developing knowledge which aids in making students think out of the box.',
        ],
        representatives: [
          {'role': 'Coordinator', 'name': 'Mrs. Sowmya M S', 'dept': 'E&IE (Assistant Professor)'},
        ],
        pdfResources: [],
      ),
      ProfessionalBodyInfo(
        id: 'fpsi',
        name: 'FPSI',
        code: 'Fluid Power Society of India',
        department: 'Mechanical & Automation Engineering',
        description: '• The Fluid Power (Oil hydraulics and Pneumatics) Industry has evolved comprehensively over the last century and has generated intensive research, efficient production systems and integrated applications.\n\n'
            '• The fluid power industry has three large segments: mobile hydraulics, industrial hydraulics and pneumatics. Historically, the mobile hydraulic segment has been the largest, accounting for about 50% of total fluid power sales.\n\n'
            '• The industrial hydraulic and pneumatic segments are nearly the same size, each with about 25% of total fluid power sales.',
        objectives: [
          'To create awareness on developing skills in the area of Fluid Power.',
          'To recognize Industry – Academia link as a unifying activity.',
          'To disseminate the tremendous potential that the fluid power industry has, to the young engineers.',
        ],
        activities: [],
        benefits: [
          'Students are made aware of the potential job opportunities in Fluid Power area.',
          'Students can do their internship programme in fluid power companies.',
          'It facilitates industrial visit to FPSI member institutes.',
          'Students can work on live projects in the industries.',
          'Faculty can be trained on fluid power area.',
          'Faculty and students can participate in Fluid Power expos, conferences and conclaves with reduced registration fee.',
        ],
        representatives: [
          {'role': 'Faculty Coordinator', 'name': 'Dr. Gowreesh S S', 'dept': 'ME (Associate Professor)'},
        ],
        pdfResources: [
          {'title': 'FPSI Chapter Overview & Events (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'isoi',
        name: 'ISOI',
        code: 'Instrument Society of India',
        department: 'Electronics & Instrumentation Engineering',
        description: '• JSSATEB has Instrument Society of India (ISOI) Forum and student members in Department of Electronics & Instrumentation Engineering coordinated by Mrs. Sowmya M. S., Asst. Professor., Dept. of E&IE.\n\n'
            '• The Society of Instrumentation professionals was established in the year 1970, with headquarters at Indian Institute of Science, Bangalore. Today it has six chapters at Delhi, Chennai, Hyderabad, Dehradun, Pune and cochin.\n\n'
            '• It strives to act as a link between academic institutions and the instrumentation industry, by organizing several programs, short-term courses, symposia and topical reviews.',
        objectives: [
          'To provide a forum for pooling the knowledge and experience of individuals, participants from scientific institutions and industrial organizations interested in promoting development of instruments and instrumentation systems.',
          'To act as an exchange bureau for dissemination of technical information by way of periodic and special publications.',
          'To organize liaison between interested entrepreneurs with technical problems in their instrumentation activities and the experts who offer to act as consultants.',
          'To engage in such activities as shall contribute towards promoting instrumentation activities.',
        ],
        activities: [],
        benefits: [
          'The students will be eligible to participate in Chapter, Section and National Level Conferences, Workshops and other activities of the students’ academic interest etc.',
          'Free journal copies throughout lifetime.',
          'One registration fee free for attending Int./national conference/ symposium organized by ISOI for one of the faculty/staff.',
          '25% concession in registration fee on short term courses/workshops organized by ISOI for faculty/staff.',
          'The students get a good exposure in the Technical area.',
        ],
        representatives: [
          {'role': 'Coordinator', 'name': 'Mrs. Sowmya M S', 'dept': 'E&IE (Asst. Professor)'},
        ],
        pdfResources: [],
      ),
      ProfessionalBodyInfo(
        id: 'iiie',
        name: 'IIIE',
        code: 'Indian Institution of Industrial Engineering',
        department: 'Industrial Engineering & Management',
        description: '• JSSATE has a membership with Indian Institution of Industrial Engineering (IIIE).\n\n'
            '• It is a non-profit organization and registered society for propagating the profession of Industrial Engineering in India, founded in 1957 and registered as a Public Trust under the Bombay Public Trust Act, 1950 with headquarters at Navi Mumbai.\n\n'
            '• IIIE is a member organization of Engineering Council of India and has instituted awards for outstanding contributions to industrial engineering.',
        objectives: [
          'Provide an opportunity for professionals in pursuing professional development or connecting with like-minded Engineering professionals.',
          'Platform for enhancing leadership & communication skill of staff & students.',
          'Organizing events which helps in improving their industrial engineering skills.',
        ],
        activities: [],
        benefits: [
          'The Society provides platform for students and Faculty in the innovative development of Industrial Engineering and its operations.',
          'Industrial Engineering and technology updates through Conferences, Seminars, Tutorials & workshop.',
          'A Forum for Paper Presentations, Quiz, Competitions and Exhibitions.',
        ],
        representatives: [
          {'role': 'Advisor', 'name': 'Dr Swamy D R', 'dept': 'IEM (Professor)'},
          {'role': 'Department Coordinator', 'name': 'Dr W Yerriswamy', 'dept': 'IEM (Associate Professor)'},
          {'role': 'Department Coordinator', 'name': 'Mrs. Vanishree Beloo', 'dept': 'IEM (Assistant Professor)'},
          {'role': 'Student Representative', 'name': 'Mr. Jagadish M', 'dept': 'IEM (3rd Year)'},
        ],
        pdfResources: [
          {'title': 'IIIE Chapter Brochure (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'acce',
        name: 'ACCE',
        code: 'Association of Consulting Civil Engineers (India)',
        department: 'Civil Engineering',
        description: '• Association of Consulting Civil Engineers (India) was formed and registered under society act in 1985 by a group of consulting Civil Engineers from Bangalore.\n\n'
            '• Initially called Association of Consulting Structural engineers, it was renamed in 1987 as Association of Consulting Civil Engineers (India).\n\n'
            '• ACCE (I) headquartered at Bangalore, has pan India presence with 5000+ members associated with 22 centres.',
        objectives: [
          'To encourage and foster the ideals of the profession and hold conferences/meetings/seminars for dissemination of knowledge among Civil Engineers and society.',
          'To promote friendship, establish rules for professional and ethical conduct, and develop social awareness and responsibility among members.',
          'To bring latest technological advancements in the world to members and prepare them to carry out futuristic designs with quality assurance.',
          'To facilitate access to technical papers, books and computer software.',
          'To arrange lectures by distinguished Engineers/Professionals from India and abroad and conduct study tours of projects.',
          'To act as spokesman for Consultants to deal with Government, Corporations and other agencies regarding policy matters.',
          'To identify areas in which Consultants can contribute to the betterment of the country like Rural Housing, Urban Development, Infrastructure, and Economic & Safe Design.',
        ],
        activities: [],
        benefits: [
          'Provides opportunity to discover hidden talent in students and facilitate a platform to exhibit technical, presentation, and communication skills in organizing events.',
          'Provides opportunity for students to interact with industry and academic experts, and fetch internships and placements in reputed industries.',
        ],
        representatives: [],
        pdfResources: [
          {'title': 'ACCE Chapter Report (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'ici',
        name: 'ICI',
        code: 'Indian Concrete Institute',
        department: 'Civil Engineering',
        description: '• Indian Concrete Institute, Bangalore center Karnataka chapter is one of the leading professional bodies in India, catering to the professional needs of individuals and organizations involved in Concrete.\n\n'
            '• Being a non-profit Organization, it is dedicated to the cause of Disseminating Knowledge on Concrete, to Promote Concrete Technology and Construction and to address the Research Needs of Concrete.',
        objectives: [
          'To promote growth of concrete construction and its sub-specializations.',
          'To disseminate information and to arrange to train personnel for the needs of changing concepts in the technology.',
          'To identify R & D problems of practical relevance to concrete construction technology.',
          'To institute and distribute awards for outstanding achievements in concrete construction technology.',
          'To arrange periodical seminars and exhibitions on the subject.',
          'To arrange annual lecture series on selected topics of relevance to concrete constructions.',
        ],
        activities: [],
        benefits: [
          'Provides opportunity to discover the hidden talent in the students and to facilitate a platform to exhibit technical, presentation, and communication skill in organising various events for students in the technical field.',
          'Provides an opportunity for students to interact with industry and academic experts also to fetch internship and placement in reputed industries.',
        ],
        representatives: [],
        pdfResources: [
          {'title': 'ICI Chapter Brochure (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'qcfi',
        name: 'QCFI',
        code: 'Quality Circle Forum of India',
        department: 'Industrial Engineering & Management',
        description: '• IEM Department has membership with “Quality Circle Forum of India”.\n\n'
            '• This forum came into existence in April 1982, as a non-profit, non-political, national professional body with the purpose of creating an environment for active involvement and participation of employees in every area of human endeavour.\n\n'
            '• QCFI enlarges its scope to develop total quality people and to improve quality of life through the concepts and philosophy of quality with QC as an essential and integral total part.',
        objectives: [
          'To provide an opportunity for professionals in pursuing professional development and quality awareness.',
          'To create a platform for enhancing leadership & communication skill of staff & students.',
          'To organize events which helps in improving their industrial engineering skills.',
        ],
        activities: [],
        benefits: [
          'The Society provides platform for students and Faculty in the innovative development of Industrial Engineering systems and Quality management practices in real world scenario.',
          'Quality Engineering principles and technological updates through Conferences, Seminars, Tutorials & workshop.',
          'A Forum for Paper Presentations, Quiz, Competitions and Exhibitions related to Quality aspects.',
        ],
        representatives: [
          {'role': 'Advisor', 'name': 'Dr Swamy D R', 'dept': 'IEM (Professor)'},
          {'role': 'Department Coordinator', 'name': 'Dr M VijayKumar', 'dept': 'IEM (Associate Professor)'},
          {'role': 'Department Coordinator', 'name': 'Mrs. Vanishree Beloo', 'dept': 'IEM (Assistant Professor)'},
          {'role': 'Student Representative', 'name': 'Ms. Priyanka H', 'dept': 'IEM (2nd Year)'},
        ],
        pdfResources: [
          {'title': 'QCFI Chapter Overview (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'bai',
        name: 'BAI',
        code: 'Builders Association of India',
        department: 'Civil Engineering',
        description: '• The Builders Association of India (BAI) student chapter represents construction contractors and civil engineering builders, fostering excellence in real estate and infrastructure development.',
        objectives: [
          'Promote ethical construction contracting and project estimation standards.',
          'Encourage modern construction equipment operation and safety management.',
        ],
        activities: [
          'Construction management conclaves and contractor interaction panels.',
          'Exhibitions on modern building materials and smart construction technology.',
        ],
        benefits: [
          'BAI student association benefits and professional builder mentorship.',
          'Direct networking with premier construction enterprises and builders.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Ramesh Kumar', 'dept': 'Civil'},
          {'role': 'Student President', 'name': 'BAI Civil Lead', 'dept': 'Civil'},
        ],
        pdfResources: [
          {'title': 'BAI Chapter Brochure (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Professional Bodies',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Professional Bodies',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Explore all professional bodies and student chapters with full descriptions, objectives, events, benefits, representatives, and in-app PDFs.',
              style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ...bodies.map((body) => Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => _openDetailModal(context, body),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                              ),
                              child: const Icon(Icons.group_rounded, color: JSSColors.primaryMaroon, size: 26),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      body.name,
                                      style: const TextStyle(
                                        color: JSSColors.primaryMaroon,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    body.code,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                      color: JSSColors.primaryMaroon,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    body.department,
                                    style: const TextStyle(
                                      color: JSSColors.textDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_ios_rounded, color: JSSColors.goldenAccent, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
