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
                      if (body.id == 'ieee') ...[
                        _buildIeeeEventTable(),
                      ] else if (body.id == 'csi') ...[
                        _buildCsiEventTable(),
                      ] else if (body.id == 'sae') ...[
                        _buildSaeEventTable(),
                      ] else if (body.id == 'iif') ...[
                        _buildIifEventTable(),
                      ] else if (body.id == 'iete') ...[
                        _buildIeteEventTable(),
                      ] else if (body.id == 'qcfi') ...[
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
                              margin: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF5F5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: JSSColors.primaryMaroon.withValues(alpha: 0.4),
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => _openPdf(context, pdf['title']!, pdf['url']!),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.picture_as_pdf,
                                            size: 20,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      pdf['title']!,
                                                      style: const TextStyle(
                                                        fontSize: 13.5,
                                                        fontWeight: FontWeight.w900,
                                                        color: JSSColors.primaryMaroon,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin: const EdgeInsets.only(left: 6),
                                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                    decoration: BoxDecoration(
                                                      color: JSSColors.primaryMaroon,
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: const Text(
                                                      'PDF',
                                                      style: TextStyle(
                                                        fontSize: 9,
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                pdf['url']!,
                                                style: const TextStyle(
                                                  fontSize: 10.5,
                                                  color: JSSColors.textMuted,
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
                                          Icons.visibility,
                                          size: 18,
                                          color: JSSColors.primaryMaroon,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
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

  Widget _buildIeeeEventTable() {
    final List<Map<String, String>> ieeeEvents = [
      {'no': '1', 'name': 'Annual IEEE International Conference & Technical Symposia', 'date': 'Ongoing Annual'},
      {'no': '2', 'name': 'Hands-on technical workshops on AI, IoT, and Embedded Systems', 'date': 'Regular Semesters'},
      {'no': '3', 'name': 'Coding challenges and hackathons with industry mentors', 'date': 'Annual Tech Fest'},
    ];
    return _buildGenericEventContainer('Events & Activities Conducted', ieeeEvents);
  }

  Widget _buildCsiEventTable() {
    final List<Map<String, String>> csiEvents = [
      {'no': '1', 'name': 'Inauguration of CSI Student Chapter by Dr. Prakash S. & Dr. Sateesh Kannegala', 'date': '27/04/2016'},
      {'no': '2', 'name': 'Technical Paper Presentations and Coding Competitions', 'date': 'Annual Events'},
      {'no': '3', 'name': 'Workshops on Python, Web Development, and Database Management', 'date': 'Regular Semesters'},
    ];
    return _buildGenericEventContainer('Events & Activities Conducted', csiEvents);
  }

  Widget _buildSaeEventTable() {
    final List<Map<String, String>> saeEvents = [
      {'no': '1', 'name': 'SAE Range Extended Electric Vehicle (REEV) Development', 'date': 'Started April 2018'},
      {'no': '2', 'name': 'SAE REEV VIRTUAL 2019', 'date': '05/02/2019'},
      {'no': '3', 'name': 'Unveiling of REEV Car at JSSATEB', 'date': '05/02/2020'},
      {'no': '4', 'name': 'Manovegam 2017 - Developed a Glow Engine Aircraft', 'date': '14/04/2017'},
      {'no': '5', 'name': 'Aero Modelling Workshop', 'date': '19/09/2017'},
      {'no': '6', 'name': 'FFS India 2017', 'date': '06/10/2017'},
      {'no': '7', 'name': 'Hybrid Two-Wheeler Championship 2017', 'date': '14/10/2017'},
    ];
    return _buildGenericEventContainer('Events & Activities Conducted', saeEvents);
  }

  Widget _buildIifEventTable() {
    final List<Map<String, String>> iifEvents = [
      {'no': '1', 'name': 'Technical Talk by Dr. Gnanamurthy K (Foundry Industry Consultant, Bengaluru) and Dr. Siddaraju (Chairman, Bengaluru Chapter)', 'date': '10/04/2019'},
    ];
    return _buildGenericEventContainer('Events & Activities Conducted', iifEvents);
  }

  Widget _buildIeteEventTable() {
    final List<Map<String, String>> ieteEvents = [
      {'no': '1', 'name': 'PCB design workshops, soldering bootcamps, and hardware assembly sessions', 'date': 'Regular Semesters'},
      {'no': '2', 'name': 'Project exhibitions centered on IoT and smart telecommunication systems', 'date': 'Annual Symposium'},
      {'no': '3', 'name': 'Technical symposia, special lectures, and hardware workshops organized by IETE Student Forum (ISF)', 'date': 'Ongoing Activities'},
    ];
    return _buildGenericEventContainer('Events & Activities Conducted', ieteEvents);
  }

  Widget _buildGenericEventContainer(String titleHeader, List<Map<String, String>> events) {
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
              const Icon(Icons.event_available_rounded, color: JSSColors.primaryMaroon, size: 20),
              const SizedBox(width: 8),
              Text(titleHeader, style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          ...events.map((ev) => Container(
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
        description: '• JSSATEB hosts an active IEEE student chapter within the Department of ECE, fostering technical innovation and professional growth.\n\n'
            '• IEEE and its members inspire a global community to innovate for a better tomorrow through its 423,000+ members in over 160 countries.\n\n'
            '• The Student Branch provides regular opportunities to meet peers, engage with industry mentors, and participate in global conferences and hackathons.',
        objectives: [
          'Participate in collaborative discussions and technical interest groups.',
          'Form specialized teams to design, develop, and deploy software and hardware projects.',
          'Discover global IEEE events, research publications, and leadership opportunities.',
        ],
        activities: [],
        benefits: [
          'Network with global technology professionals and researchers.',
          'Access prestigious IEEE publications and digital libraries.',
          'Establish a professional profile highlighting technical accomplishments.',
        ],
        representatives: [
          {'role': 'Branch Counselor', 'name': 'Dr. K. N. Sunil', 'dept': 'ECE'},
          {'role': 'Student Chair', 'name': 'IEEE Executive Committee', 'dept': 'ECE'},
        ],
        pdfResources: [
          {'title': 'IEEE Activities & Details Report (PDF)', 'url': 'https://jssateb.ac.in/assets/JSSATEB-ECE%20DEPARTMENT%20_IEEE%20Details_Activities.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'csi',
        name: 'CSI',
        code: 'Computer Society of India (CSI)',
        department: 'Computer Science & Engineering & Information Science',
        description: '• JSSATEB is a proud Institutional Member (Membership Number I00573) of the Computer Society of India (CSI).\n\n'
            '• Founded in 1965, CSI is India’s largest and most professionally managed association of IT professionals with 100,000+ members and 511 student branches.\n\n'
            '• The JSSATEB Student Chapter was inaugurated on April 27, 2016, to drive excellence in computing, programming, and software engineering.',
        objectives: [
          'Join Special Interest Groups (SIG) for research, coding, and emerging IT domains.',
          'Organize and attend expert guest lectures by leading software architects and scientists.',
          'Bridge the gap between academia and industry through interactive tech talks.',
          'Publish student research papers in CSI Communications and Journal of Computing.',
        ],
        activities: [],
        benefits: [
          'Network with distinguished IT industry leaders and brilliant researchers.',
          'Access industry-recognized CSI certification programs.',
          'Avail financial assistance through CSI minor research project grants up to Rs. 50,000.',
        ],
        representatives: [
          {'role': 'Institution Coordinator', 'name': 'Dr. Naveen N.C', 'dept': 'CSE (Professor & HOD)'},
          {'role': 'Institution Coordinator', 'name': 'Dr. Dayananda P', 'dept': 'ISE (Professor)'},
          {'role': 'Student Branch Coordinator', 'name': 'Dr. Sneha Y.S', 'dept': 'CSE (Associate Professor)'},
          {'role': 'Student-Representative', 'name': 'Ms. Greeta Pearl', 'dept': 'CSE (3rd Year)'},
        ],
        pdfResources: [
          {'title': 'CSI Activities Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/CSI.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'sae',
        name: 'SAE',
        code: 'Society of Automotive Engineers',
        department: 'Mechanical & Automation Engineering',
        description: '• SAEINDIA is the premier professional society catering to mobility engineers across Automobile, Aerospace, and Off-Highway sectors.\n\n'
            '• Fully supported by leading automotive OEMs, Tier-1/Tier-2 suppliers, and government research institutions.\n\n'
            '• Organizes national-level design competitions and engineering championships for aspiring student innovators.',
        objectives: [
          'Provide a dynamic platform for students to exhibit hands-on technical skills, vehicle design fabrication, and team leadership.',
          'Promote practical engineering solutions for modern electric mobility and aerospace applications.',
        ],
        activities: [],
        benefits: [
          'Compete in prestigious national events like BAJA SAEINDIA and SUPRA SAEINDIA.',
          'Participate in the Skill India Program and A World in Motion (AWIM).',
          'Gain hands-on exposure through Manovegam, TIFAN, and Aero Design challenges.',
        ],
        representatives: [
          {'role': 'Faculty Coordinator', 'name': 'Dr. Devappa', 'dept': 'ME'},
          {'role': 'Faculty Coordinator', 'name': 'Dr. Sathish Seth', 'dept': 'ECE'},
          {'role': 'Faculty Coordinator', 'name': 'Mr. Prabhushankar M R', 'dept': 'IEM'},
        ],
        pdfResources: [
          {'title': 'SAE Activities Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/SAEActivites.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iif',
        name: 'IIF',
        code: 'Institute of Indian Foundrymen',
        department: 'Mechanical Engineering',
        description: '• Established in 1950 to promote education, research, training, and technological advancement in the Indian foundry industry.\n\n'
            '• Serves the nation through 26 local chapters under four regional offices in Kolkata, Delhi, Mumbai, and Chennai.\n\n'
            '• Proud member of the World Foundrymen Organisation (WFO) and Confederation of Indian Industry (CII).',
        objectives: [
          'Organize industrial visits and direct interactions with leading foundry industrialists.',
          'Invite expert practitioners for technical talks and guest lectures.',
          'Facilitate professional student internships and industry-sponsored projects.',
          'Promote foundry-related academic courses and joint R&D seminars.',
        ],
        activities: [],
        benefits: [
          'Acquire practical knowledge in latest metal casting and advanced manufacturing technologies.',
          'Enhance skill development and establish direct career connections with foundry experts.',
        ],
        representatives: [
          {'role': 'Coordinator', 'name': 'Mr. Srikantamurty', 'dept': 'ME (Assistant Professor)'},
        ],
        pdfResources: [
          {'title': 'IIF Activities Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/IIFActivites.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iete',
        name: 'IETE',
        code: 'Institution of Electronics and Telecommunication Engineers',
        department: 'Electronics & Communication Engineering',
        description: '• JSSATEB is an active Organization Member of IETE, the national apex body of professional engineers in Electronics, Telecommunications, and IT.\n\n'
            '• Reaches over 1,25,000 members through 63 centers spread across India and abroad.\n\n'
            '• Dedicated to advancing hardware prototyping, wireless communications, and embedded systems education.',
        objectives: [
          'Plan and execute regular technical programs, hands-on workshops, and exhibitions.',
          'Provide a common collaborative platform for curriculum discussions and career opportunities.',
          'Facilitate technical site visits, R&D lab training, and hardware project guidance.',
          'Cultivate teamwork, self-reliance, and professional ethics among student members.',
        ],
        activities: [],
        benefits: [
          'Regular interaction with regional IETE chapters and corporate R&D leaders.',
          'Substantial improvement in technical competence and career placement potential.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Geetha M.', 'dept': 'ECE'},
          {'role': 'Student Convener', 'name': 'ISF Committee', 'dept': 'ECE'},
        ],
        pdfResources: [
          {'title': 'IETE Activities Report (PDF)', 'url': 'https://jssateb.ac.in/assets/JSSATEB-ECE%20DEPARTMENT%20_IETE%20Details_activities.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iste',
        name: 'ISTE',
        code: 'Indian Society for Technical Education',
        department: 'Electronics & Instrumentation Engineering',
        description: '• Premier non-profit national professional society for technical education in India with 1.28L+ teachers and 5.35L+ students.\n\n'
            '• Dedicated to the continuous professional growth of educators and holistic personality development of engineering students.\n\n'
            '• Encompasses 2,740+ institutional members, including premier IITs, IISc, and NITs.',
        objectives: [
          'Provide rigorous training and guidance for superior learning skills and technical communication.',
          'Update pedagogical expertise and technical know-how for technical teachers and administrators.',
          'Contribute actively to developing top-tier professional engineers demanded by modern industries.',
        ],
        activities: [],
        benefits: [
          'Participate in exclusive state, sectional, and national level student conventions.',
          'Direct exposure to eminent scientists, researchers, and industrial leaders.',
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
        description: '• Dedicated to advancing Oil Hydraulics and Pneumatics technology across mobile and industrial engineering sectors.\n\n'
            '• Covers mobile hydraulics (50%), industrial hydraulics (25%), and pneumatics (25%).\n\n'
            '• Acts as the primary bridge connecting academic institutions with industrial fluid power manufacturers.',
        objectives: [
          'Create technical awareness and advanced skill development in fluid power systems.',
          'Foster robust Industry-Academia collaborations through joint programs and expert talks.',
          'Disseminate career opportunities in automation and fluid power to young engineers.',
        ],
        activities: [],
        benefits: [
          'Exclusive student internship opportunities in top fluid power companies.',
          'Discounted access to national expositions, conferences, and technical conclaves.',
        ],
        representatives: [
          {'role': 'Faculty Coordinator', 'name': 'Dr. Gowreesh S S', 'dept': 'ME (Associate Professor)'},
        ],
        pdfResources: [
          {'title': 'FPSI Activities Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/FPSI_Activites.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'isoi',
        name: 'Instrument Society of India',
        code: 'Instrument Society of India',
        department: 'Electronics & Instrumentation Engineering',
        description: '• Established in 1970 at IISc Bangalore with 6 prominent regional chapters across India.\n\n'
            '• Serves as a vital technical bridge between educational institutions and the instrumentation industry.\n\n'
            '• Conducts specialized short-term courses, symposia, topical reviews, and hands-on hardware training.',
        objectives: [
          'Pool knowledge and expertise to advance instruments and measurement systems.',
          'Disseminate technical publications and industry requirement updates.',
          'Organize expert consultancy linkages for entrepreneurs facing technical challenges.',
        ],
        activities: [],
        benefits: [
          'Receive free lifetime journal subscriptions and conference registration perks.',
          'Avail 25% fee concessions on specialized short-term courses and workshops.',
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
        description: '• Registered non-profit society (founded 1957, Navi Mumbai) dedicated to propagating Industrial Engineering in India.\n\n'
            '• Affiliated with the Engineering Council of India and acts as a national professional authority.\n\n'
            '• Institutes prestigious performance excellence awards for individuals and progressive organizations.',
        objectives: [
          'Provide structured opportunities for professional development and industrial networking.',
          'Enhance leadership, problem-solving, and communication skills of staff and students.',
          'Organize specialized industrial engineering workshops and management conclaves.',
        ],
        activities: [],
        benefits: [
          'Platform for innovative development in industrial engineering and operations research.',
          'Regular technological updates through conferences, seminars, and exhibitions.',
        ],
        representatives: [
          {'role': 'Advisor', 'name': 'Dr Swamy D R', 'dept': 'IEM (Professor)'},
          {'role': 'Department Coordinator', 'name': 'Dr W Yerriswamy', 'dept': 'IEM (Associate Professor)'},
          {'role': 'Department Coordinator', 'name': 'Mrs. Vanishree Beloo', 'dept': 'IEM (Assistant Professor)'},
          {'role': 'Student Representative', 'name': 'Mr. Jagadish M', 'dept': 'IEM (3rd Year)'},
        ],
        pdfResources: [
          {'title': 'IIIE IEM Professional Societies Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/IIIE_IEM_Professionalsocieties.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'acce',
        name: 'ACCE',
        code: 'Association of Consulting Civil Engineers (India)',
        department: 'Civil Engineering',
        description: '• Formed and registered in 1985 by a visionary group of consulting civil engineers from Bangalore.\n\n'
            '• Headquartered in Bangalore with a robust pan-India network of 5,000+ members across 22 regional centres.\n\n'
            '• Promotes professional excellence and ethical standards in civil engineering consultancy.',
        objectives: [
          'Foster professional ideals and disseminate knowledge through technical conferences and seminars.',
          'Promote ethical conduct, fellowship, and social responsibility among civil engineers.',
          'Introduce global technological advancements in structural design and quality construction.',
        ],
        activities: [],
        benefits: [
          'Discover hidden student talents and exhibit technical presentation skills.',
          'Direct interaction with industry experts leading to internships and career placements.',
        ],
        representatives: [],
        pdfResources: [
          {'title': 'ACCE Civil Chapter Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/ACCE-Civil.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'ici',
        name: 'ICI',
        code: 'Indian Concrete Institute',
        department: 'Civil Engineering',
        description: '• Premier non-profit professional body catering to individuals and organizations involved in concrete technology.\n\n'
            '• Dedicated to disseminating knowledge, promoting advanced concrete construction, and addressing industry R&D needs.',
        objectives: [
          'Promote the structural growth of concrete construction and sub-specializations.',
          'Train personnel on changing concepts and modern mix-design practices.',
          'Identify practical R&D problems and institute awards for concrete innovations.',
        ],
        activities: [],
        benefits: [
          'Platform to exhibit technical expertise and communication skills in events.',
          'Interaction with industry leaders for technical internships and placements.',
        ],
        representatives: [],
        pdfResources: [
          {'title': 'ICI Chapter Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/ICI.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'qcfi',
        name: 'QCFI',
        code: 'Quality Circle Forum of India',
        department: 'Industrial Engineering & Management',
        description: '• Established in April 1982 as a non-profit national body fostering employee involvement and total quality management.\n\n'
            '• Focuses on developing total quality people and improving quality of life through Quality Circles (QC) and Kaizen.',
        objectives: [
          'Provide opportunities for professional development and continuous quality awareness.',
          'Create platforms for enhancing leadership, problem-solving, and communication skills.',
          'Organize events aimed at mastering industrial engineering and TQM principles.',
        ],
        activities: [],
        benefits: [
          'Platform for innovative Industrial Engineering and TQM implementation.',
          'Exposure to paper presentations, national student conventions, and QC competitions.',
        ],
        representatives: [
          {'role': 'Advisor', 'name': 'Dr Swamy D R', 'dept': 'IEM (Professor)'},
          {'role': 'Department Coordinator', 'name': 'Dr M VijayKumar', 'dept': 'IEM (Associate Professor)'},
          {'role': 'Department Coordinator', 'name': 'Mrs. Vanishree Beloo', 'dept': 'IEM (Assistant Professor)'},
          {'role': 'Student Representative', 'name': 'Ms. Priyanka H', 'dept': 'IEM (2nd Year)'},
        ],
        pdfResources: [
          {'title': 'QCFI Chapter Report (PDF)', 'url': 'https://jssateb.ac.in/assets/images/pdf/QCFI.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'bai',
        name: 'BAI',
        code: 'Builders Association of India',
        department: 'Civil Engineering',
        description: '• The sole all-India apex representative body of civil engineering construction companies (founded in 1941).\n\n'
            '• Features 15,000+ direct members across 148+ centres and over 1,00,000 indirect members.',
        objectives: [
          'Promote unity, brotherhood, and healthy cooperation among construction contractors.',
          'Ensure efficient project completion without time or cost overruns through client-contractor liaison.',
          'Collaborate with Government bodies (PWD/CPWD) to modernize construction specifications.',
        ],
        activities: [],
        benefits: [
          'Discover hidden talents and exhibit professional presentation skills in conclaves.',
          'Direct networking with leading construction enterprises and real estate developers.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Ramesh Kumar', 'dept': 'Civil'},
          {'role': 'Student President', 'name': 'BAI Civil Lead', 'dept': 'Civil'},
        ],
        pdfResources: [],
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
