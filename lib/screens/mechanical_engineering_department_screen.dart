import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class MechanicalEngineeringDepartmentScreen extends StatefulWidget {
  const MechanicalEngineeringDepartmentScreen({super.key});

  @override
  State<MechanicalEngineeringDepartmentScreen> createState() => _MechanicalEngineeringDepartmentScreenState();
}

class _MechanicalEngineeringDepartmentScreenState extends State<MechanicalEngineeringDepartmentScreen> {
  final Set<String> _expandedSubSections = {};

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

  void _openImageViewer(BuildContext context, String assetPath, String title) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Container(
          decoration: BoxDecoration(
            color: JSSColors.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: JSSColors.goldenAccent, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                color: JSSColors.primaryMaroon,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                      tooltip: 'Close',
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.image_rounded, size: 48, color: JSSColors.textMuted),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    final isExpanded = _expandedSubSections.contains(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              if (isExpanded) {
                _expandedSubSections.remove(title);
              } else {
                _expandedSubSections.add(title);
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                      ),
                      child: Icon(icon, color: JSSColors.primaryMaroon, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w900,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: JSSColors.primaryMaroon,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  const Divider(color: JSSColors.goldenAccent, height: 1),
                  const SizedBox(height: 10),
                  content,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextContent(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: JSSColors.textDark,
          fontSize: 12.5,
          height: 1.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildPdfCard(String title, String url) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
          onTap: () => _openPdf(context, title, url),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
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
                              title,
                              style: const TextStyle(
                                fontSize: 13,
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
                        url,
                        style: const TextStyle(
                          fontSize: 10,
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
    );
  }

  Widget _buildRobustImage(String basePath) {
    return Image.asset(
      '$basePath.jpeg',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        '$basePath.jpg',
        fit: BoxFit.cover,
        errorBuilder: (context, err1, st1) => Image.asset(
          '$basePath.png',
          fit: BoxFit.cover,
          errorBuilder: (context, err2, st2) => Container(
            color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
            child: const Center(
              child: Icon(Icons.image_rounded, size: 40, color: JSSColors.primaryMaroon),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfraHighlight({required IconData icon, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: JSSColors.primaryMaroon, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 11.5,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResearchHighlight({required IconData icon, required String title, required String description}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: JSSColors.primaryMaroon, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 11.5,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLibrarySection() {
    final subjects = [
      'Elements of Mechanical Engineering',
      'Engineering Graphics',
      'Computer Aided Machine Drawing',
      'Strength of Materials',
      'Mechanics of Materials',
      'Basic Thermodynamics',
      'Applied Thermodynamics',
      'Fluid Mechanics',
      'Material Science',
      'Metal Casting & Welding',
      'Manufacturing Process I, II & III',
      'Design of Machine Elements - I & II',
      'Dynamics of Machines',
      'Turbomachines',
      'Heat & Mass Transfer',
      'Non-Traditional Machining',
      'Finite Element Method',
      'CIM & Automation',
      'Robotics',
      'Smart Materials',
      'Additive Manufacturing',
      'Automobile Engineering',
      'Product Life Cycle Management',
      'Control Engineering',
      'Operations Research',
      'Composite Materials',
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Department Library (First Floor)',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
          ),
          const SizedBox(height: 8),
          const Text(
            'Located on the First Floor with an area of 27.87 Sq.Mts. The library has a collection of around 545 books contributed by student and faculty members. It features a seating capacity of 30, a projector, and a whiteboard for meetings & discussions.',
            style: TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.4, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Icon(Icons.access_time_rounded, size: 14, color: JSSColors.primaryMaroon),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Hours: Tuesday, Wednesday & Friday (1:45 PM – 4:45 PM)',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Available Subject Collection (1st to 8th Semester VTU Syllabus):',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 11.5),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: subjects.map((subj) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              ),
              child: Text(
                subj,
                style: const TextStyle(color: JSSColors.textDark, fontSize: 11, fontWeight: FontWeight.w600),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  // 1. PROGRAM EDUCATIONAL OBJECTIVES
  Widget _buildPeoSection() {
    return _buildSectionCard(
      title: 'PROGRAM EDUCATIONAL OBJECTIVES',
      icon: Icons.track_changes_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(85), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Educational Objectives :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          for (var peo in [
            ['PEO - 1', 'Graduates shall have sound knowledge in Mechanical Engineering domain.'],
            ['PEO - 2', 'Graduates shall have necessary skills for addressing industry and societal needs.'],
            ['PEO - 3', 'Graduates shall show professionalism in engineering practices for life - long learning with positive attitude.'],
          ])
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                Padding(padding: const EdgeInsets.all(8), child: Text(peo[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                Padding(padding: const EdgeInsets.all(8), child: Text(peo[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
              ],
            ),
        ],
      ),
    );
  }

  // 2. PROGRAM SPECIFIC OUTCOMES
  Widget _buildPsoSection() {
    return _buildSectionCard(
      title: 'PROGRAM SPECIFIC OUTCOMES',
      icon: Icons.domain_rounded,
      content: Table(
        border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
        columnWidths: const {0: FixedColumnWidth(85), 1: FlexColumnWidth()},
        children: [
          const TableRow(
            decoration: BoxDecoration(color: JSSColors.primaryMaroon),
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('PSO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
              Padding(padding: EdgeInsets.all(8), child: Text('Program Specific Outcomes :-The Graduates will be able to:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
          for (var pso in [
            ['PSO-1', 'Apply the acquired knowledge in design, thermal, manufacturing, and interdisciplinary areas for solving industry-related problems.'],
            ['PSO-2', 'Solve complex Mechanical Engineering problems using appropriate software tools.'],
          ])
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                Padding(padding: const EdgeInsets.all(8), child: Text(pso[0], style: const TextStyle(color: JSSColors.primaryMaroon, fontSize: 11.5, fontWeight: FontWeight.bold))),
                Padding(padding: const EdgeInsets.all(8), child: Text(pso[1], style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.3, fontWeight: FontWeight.w500))),
              ],
            ),
        ],
      ),
    );
  }

  // 3. DEPARTMENT ADVISORY BOARD / COMMITTEE
  Widget _buildDabSection() {
    return _buildSectionCard(
      title: 'DEPARTMENT ADVISORY BOARD / COMMITTEE',
      icon: Icons.group_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('The department Academic Advisory Board comprises HOD, senior faculty member, one external academician, one parent, one member from industry, one alumni member and two student members. The committee will review the academic quality and suggest improvements in the related areas.'),
          const SizedBox(height: 12),
          _buildPdfCard('Mechanical Department Advisory Board', 'https://jssateb.ac.in/assets/images/mechanical/DAB%20-%202026_REVISED%20(1).pdf'),
          const SizedBox(height: 12),
          const Text('Program Assessment Committee:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            'Program Assessment Committee – PAC is constituted to assess the academic process of the program.\n\n'
            'The following are the roles of the Program Assessment Committee:\n'
            '1. Assist in framing Course Outcomes and mapping COs to POs / PSOs.\n'
            '2. Contribute in the Teaching Learning Process of the program.\n'
            '3. Suggest the additional assessment techniques other than CIE.\n'
            '4. Verify the course and program attainment process.\n'
            '5. Verify the action plans and their attainment in each course.',
          ),
          const SizedBox(height: 10),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(), 2: IntrinsicColumnWidth()},
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('Sl.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Name & Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Role', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var pac in [
                ['1', 'Dr. Raghavendra B V (Associate Professor)', 'Chairman'],
                ['2', 'Dr. Anandkumar R Annigeri (Professor)', 'Member'],
                ['3', 'Dr. Mruthunjaya M (Associate Professor)', 'Member'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[1], style: const TextStyle(fontSize: 11.5, color: JSSColors.textDark, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(pac[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // 4. INFRASTRUCTURE FACILITY
  Widget _buildInfrastructureSection() {
    final labGallery = [
      {'title': 'Foundry, Forging & Welding Lab', 'img': 'assets/images/mech_foundry_lab'},
      {'title': 'Heat Transfer Lab', 'img': 'assets/images/mech_heat_transfer_lab'},
      {'title': 'Design Lab', 'img': 'assets/images/mech_design_lab'},
      {'title': 'Materials Testing Lab', 'img': 'assets/images/mech_materials_testing_lab'},
      {'title': 'Mech. Measurements & Metrology', 'img': 'assets/images/mech_metrology_lab'},
      {'title': 'Workshop & Machine Shop', 'img': 'assets/images/mech_machine_shop_lab'},
      {'title': 'Fluid Mechanics Lab', 'img': 'assets/images/mech_fluid_mechanics_lab'},
      {'title': 'Energy Conversion Lab', 'img': 'assets/images/mech_energy_conversion_lab'},
      {'title': 'Skill Laboratory', 'img': 'assets/images/mech_skill_lab'},
    ];

    return _buildSectionCard(
      title: 'INFRASTRUCTURE FACILITY',
      icon: Icons.home_work_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfraHighlight(
            icon: Icons.tv_rounded,
            title: 'Smart Classrooms',
            subtitle: 'Spacious & well-ventilated classrooms with LCD Projectors, computers, green glass boards, and podiums.',
          ),
          _buildInfraHighlight(
            icon: Icons.local_library_rounded,
            title: 'Department Library',
            subtitle: 'First floor library with 545+ books, seating capacity of 30, and audiovisual facilities.',
          ),
          _buildInfraHighlight(
            icon: Icons.precision_manufacturing_rounded,
            title: 'Advanced Laboratories',
            subtitle: 'State-of-the-art laboratories and computer centres equipped with modern machinery and testing rigs.',
          ),
          _buildInfraHighlight(
            icon: Icons.handshake_rounded,
            title: 'BMW & Toyota Skill Laboratory',
            subtitle: 'Skill Next BMW 8-Speed Turbo Engine and Toyota Etios/Innova 4-Stroke Diesel Engines with gearboxes.',
          ),
          const SizedBox(height: 14),
          const Text('Details of Lab Facilities:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FlexColumnWidth(1.2),
              1: FlexColumnWidth(2),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var lab in [
                ['Foundry, Forging and Welding Lab', 'Hearth Furnace, Blower, Sand Testing Equipment, Mould Boxes and Hand tools, Welding Machine'],
                ['Heat Transfer Lab', 'Refrigeration and Air conditioner test rigs, Heat Exchanger, Emissivity Apparatus, Thermal Conductivity Apparatus, Natural and Forced Convection Apparatus'],
                ['Design Lab', 'Photo Elastic Bench, Balancing, Whirling of Shaft, Governors, Gyroscope, Frequency Measuring set up'],
                ['Materials Testing Lab', 'Computerized Universal Testing Machine, Torsion Testing, Impact testing, Hardness testing, Wear Testing, Metallurgical Microscope'],
                ['Mechanical Measurements and Metrology Lab', 'Comparators, Gauges, Standard wire set, Bench Centre, Profile Projector, Talysurf, Dynamometers, Optical flat, Auto Collimator'],
                ['Workshop and Machine Shop Practice', 'Lathe Machines, Milling Machines, Shaping Machines, Drilling Machines, Grinding Machines, Power Hack saw, Bench and Leg Vices, Bench Grinder'],
                ['Fluid Mechanics Lab', 'Turbines, Compressor, Blower, Pumps, Discharge Measuring Devices, Impact of jet on Vanes'],
                ['Energy Conversion Lab', 'Petrol Engines, Diesel Engines, Flash and Fire point Tester, Viscometer, Calorimeter, VCR Engine test rig.'],
                ['Skill Laboratory', 'BMW Car Engine, Toyota Innova Four Stroke Four Cylinder Diesel Engine, Toyota Liva Four Stroke Four Cylinder Diesel Engine and Toyota Liva Car Gear Box'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(lab[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(lab[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Additional Lab Facility:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FlexColumnWidth(1.2),
              1: FlexColumnWidth(2),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('Name of the Laboratory', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Name of the Important Equipment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(8), child: Text('Energy Conversion Lab', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                  const Padding(padding: EdgeInsets.all(8), child: Text('• Four stroke diesel engines (Toyota Etios - Liva) with gear box and transmission system (for assembling and disassembling).\n• Cut section of four stroke diesel engine (INNOVA) with gear box and transmission system along with the differential (For demonstration).\n• Eight-speed Turbo Engine with transmission system under BMW’s Skill Next initiative to develop technical competencies in students.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Class Room:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          _buildTextContent('Department has spacious & well-ventilated class rooms with adequate seating capacity. Each class room is provided with Computer system, LCD Projector with screen facility for Audio/ Visual purpose. In addition green glass board and Podium are provided in each class rooms.'),
          const SizedBox(height: 14),
          const Text('Department Library:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildLibrarySection(),
          const SizedBox(height: 16),
          const Text('Photo Gallery:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: labGallery.length,
            itemBuilder: (context, index) {
              final lab = labGallery[index];
              return InkWell(
                onTap: () => _openImageViewer(context, lab['img']!, lab['title']!),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _buildRobustImage(lab['img']!),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        color: JSSColors.primaryMaroon,
                        child: Text(
                          lab['title']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
    );
  }

  // 5. TEACHING FACULTY
  Widget _buildFacultySection() {
    return _buildSectionCard(
      title: 'TEACHING FACULTY',
      icon: Icons.people_rounded,
      content: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 780),
          child: Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(30),
              1: FixedColumnWidth(125),
              2: FixedColumnWidth(155),
              3: FixedColumnWidth(100),
              4: FixedColumnWidth(55),
              5: FixedColumnWidth(70),
              6: FixedColumnWidth(75),
              7: FixedColumnWidth(65),
              8: FlexColumnWidth(1),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Faculty Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Qualification\n(Specialization)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Desig.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Exp.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('DOJ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Assoc.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text('Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text('Email-Id', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var fac in [
                {
                  'no': '1',
                  'name': 'Dr. Bhimasen Soragaon',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Operations Management)',
                  'desig': 'Professor',
                  'exp': '27',
                  'doj': '23-1-12',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/JSSATEB_Faculty_Profile_Dr.BhimsenSoragaon.pdf',
                  'email': 'drbhimsensoragaon@jssateb.ac.in'
                },
                {
                  'no': '2',
                  'name': 'Dr. B G Prashantha',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Thermo Acoustic Refrigeration)',
                  'desig': 'Assistant Professor',
                  'exp': '19',
                  'doj': '14-6-06',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_%20Profile_Dr.BGPrashantha.pdf',
                  'email': 'prashanthbg@jssateb.ac.in'
                },
                {
                  'no': '3',
                  'name': 'Dr. Anil Kumar. K.S.',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Friction Stir Welding & Processing)',
                  'desig': 'Assistant Professor & Head',
                  'exp': '20',
                  'doj': '19-9-08',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/Brife%20CV_Dr%20ANILKUMAR%20KS%20(2).pdf',
                  'email': 'anilkumarks@jssateb.ac.in'
                },
                {
                  'no': '4',
                  'name': 'Mr. Nagaraja. T. K.',
                  'qual': 'B.E., M.Tech., (Ph.D)\n(Composite Materials)',
                  'desig': 'Assistant Professor',
                  'exp': '21',
                  'doj': '15-9-08',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_Profile_Mr.Nagaraja.T.K..pdf',
                  'email': 'nagarajatk@jssateb.ac.in'
                },
                {
                  'no': '5',
                  'name': 'Mr. Kousik. S.',
                  'qual': 'B.E., M.Tech.\n(Machine Design)',
                  'desig': 'Assistant Professor',
                  'exp': '12',
                  'doj': '23-9-09',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_profile_Mr.Kousik.S..pdf',
                  'email': 'skousik@jssateb.ac.in'
                },
                {
                  'no': '6',
                  'name': 'Dr. Srikantamurthy J. S',
                  'qual': 'B.E., M.Tech., (Ph.D).\n(Production, Manufacturing)',
                  'desig': 'Assistant Professor',
                  'exp': '12',
                  'doj': '01-9-11',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_Profile_Mr.SrikantamurthyJ.S.pdf',
                  'email': 'jssrikantamurthy@jssateb.ac.in'
                },
                {
                  'no': '7',
                  'name': 'Dr. B. N. Venkatesha',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Manufacturing Science & Engg)',
                  'desig': 'Assistant Professor',
                  'exp': '13',
                  'doj': '29-12-11',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_Profile_Dr.B.N.Venkatesha.pdf',
                  'email': 'venkateshbn@jssateb.ac.in'
                },
                {
                  'no': '8',
                  'name': 'Dr. Devappa',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Machine Design)',
                  'desig': 'Assistant Professor',
                  'exp': '23',
                  'doj': '30-12-11',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_Profile_Dr.Devappa.pdf',
                  'email': 'devappa@jssateb.ac.in'
                },
                {
                  'no': '9',
                  'name': 'Dr. G.M. Swamy',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Production, Manufacturing Engg)',
                  'desig': 'Assistant Professor',
                  'exp': '24',
                  'doj': '18-8-12',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/JSSATEB_Faculty_profile_Dr.G.M.Swamy.pdf',
                  'email': 'gmswamy@jssateb.ac.in'
                },
                {
                  'no': '10',
                  'name': 'Dr. Siddappa. P.N.',
                  'qual': 'B.E., M.Tech., Ph.D.\n(Composite Materials)',
                  'desig': 'Assistant Professor',
                  'exp': '23',
                  'doj': '18-8-12',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/JSSATEB_Faculty_profile_Dr.Siddappa.P.N.pdf',
                  'email': 'siddappapn@jssateb.ac.in'
                },
                {
                  'no': '11',
                  'name': 'Dr. Umamaheshwar Hebbal',
                  'qual': 'B.E., M.Tech., (Ph.D).\n(Nano Fluids)',
                  'desig': 'Assistant Professor',
                  'exp': '15',
                  'doj': '06-8-15',
                  'assoc': 'Regular',
                  'pdf': 'https://jssateb.ac.in/assets/images/mechanical/profiles/JSSATEB_Faculty_Profile_Mr.UmamaheshwarHebbal.pdf',
                  'email': 'umamaheshwarhebbal@jssateb.ac.in'
                },
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['no']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['name']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['qual']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['desig']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['exp']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['doj']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6), child: Text(fac['assoc']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                      child: InkWell(
                        onTap: () => _openPdf(context, '${fac['name']} Profile', fac['pdf']!),
                        child: const Text('Click Here', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center),
                      ),
                    ),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), child: Text(fac['email']!, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 6. TECHNICAL STAFF
  Widget _buildTechnicalStaffSection() {
    return _buildSectionCard(
      title: 'TECHNICAL STAFF',
      icon: Icons.support_agent_rounded,
      content: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 700),
          child: Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(30),
              1: FlexColumnWidth(1.6),
              2: FlexColumnWidth(1.3),
              3: FlexColumnWidth(1.1),
              4: FixedColumnWidth(55),
              5: FlexColumnWidth(1.8),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                ],
              ),
              for (var tech in [
                {'no': '1', 'name': 'Mr. Manju C.M', 'qual': 'BE (Mechanical Engineering)', 'desig': 'Foreman', 'exp': '20', 'email': 'manjucm@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. S.S.Prasanna.', 'qual': 'ITI(Fitter)', 'desig': 'Instructor', 'exp': '31', 'email': 'prasannass@jssateb.ac.in'},
                {'no': '3', 'name': 'Mr. Kanthappa S', 'qual': 'Diploma (Mechanical)', 'desig': 'Instructor', 'exp': '26', 'email': 'kanthappa@jssateb.ac.in'},
                {'no': '4', 'name': 'Mr. Suresh.M.P.', 'qual': 'Diploma (Mechanical)', 'desig': 'Instructor', 'exp': '17', 'email': 'sureshmp@jssateb.ac.in'},
                {'no': '5', 'name': 'Mr. Shivakumar S', 'qual': 'BE (Mechanical Engineering)', 'desig': 'Instructor', 'exp': '5', 'email': 'shivakumars@jssateb.ac.in'},
                {'no': '6', 'name': 'Mr. Sachin.P', 'qual': 'Diploma (Mechanical)', 'desig': 'Instructor', 'exp': '5', 'email': 'sachinp@jssateb.ac.in'},
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(tech['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(tech['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(tech['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 7. SUPPORTING STAFF
  Widget _buildSupportingStaffSection() {
    return _buildSectionCard(
      title: 'SUPPORTING STAFF',
      icon: Icons.badge_rounded,
      content: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 700),
          child: Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(30),
              1: FlexColumnWidth(1.6),
              2: FlexColumnWidth(1.1),
              3: FlexColumnWidth(1.3),
              4: FixedColumnWidth(55),
              5: FlexColumnWidth(1.8),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Qualification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Designation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text('Exp. Yrs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text('Email-ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5))),
                ],
              ),
              for (var supp in [
                {'no': '1', 'name': 'Mr. Puneeth.S', 'qual': 'ITI(Fitter)', 'desig': 'Lab Helper', 'exp': '13', 'email': 'Puneeths@jssateb.ac.in'},
                {'no': '2', 'name': 'Mr. Balamahadevaswamy B N', 'qual': 'ITI(Fitter)', 'desig': 'Lab Helper', 'exp': '14', 'email': 'balamahadevswamy@jssateb.ac.in'},
                {'no': '3', 'name': 'Mr. Kishor C M', 'qual': 'ITI(Fitter)', 'desig': 'Lab Helper', 'exp': '15', 'email': 'kishorecm@jssateb.ac.in'},
                {'no': '4', 'name': 'Mr. Mahesha. B.', 'qual': 'ITI(Fitter)', 'desig': 'Lab Helper', 'exp': '6', 'email': 'maheshab@jssateb.ac.in'},
                {'no': '5', 'name': 'Mr. Nagaraju. B.S', 'qual': 'B.A', 'desig': 'Attender', 'exp': '12', 'email': 'nagarajubs@jssateb.ac.in'},
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8), child: Text(supp['no']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['name']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['qual']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['desig']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8), child: Text(supp['exp']!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8), child: Text(supp['email']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.primaryMaroon))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 8. FDPS/CONFERENCES/WORKSHOPS ORGANIZED
  Widget _buildFdpSection() {
    return _buildSectionCard(
      title: 'FDPS/CONFERENCES/WORKSHOPS ORGANIZED',
      icon: Icons.event_note_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('FDPs / Conferences / Workshops Organized', 'https://jssateb.ac.in/assets/images/mechanical/FDP-Conference-Workshop-Organised.pdf'),
        ],
      ),
    );
  }

  // 9. DEPARTMENT FORUM
  Widget _buildForumSection() {
    Widget buildForumCard({
      required String title,
      required String description,
      required List<String> objectives,
    }) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFAF8F3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: JSSColors.primaryMaroon,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                color: JSSColors.textDark,
                fontSize: 12,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (objectives.isNotEmpty) ...[
              const SizedBox(height: 10),
              const Text(
                'Scope & Objectives:',
                style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 11.5),
              ),
              const SizedBox(height: 4),
              for (var obj in objectives)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text('• $obj', style: const TextStyle(color: JSSColors.textDark, fontSize: 11.5, height: 1.35)),
                ),
            ],
          ],
        ),
      );
    }

    return _buildSectionCard(
      title: 'DEPARTMENT FORUM',
      icon: Icons.forum_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildForumCard(
            title: 'SAEINDIA (Society of Automotive Engineers, India)',
            description: 'SAEINDIA (https://saeindia.org) focuses on mobility professionals across Automobile, Aerospace, and Off-Highway sectors. Supported by OEMs, Tier 1/2 Suppliers, and Government Institutions, SAEINDIA hosts flagship events providing technical content for engineering students.',
            objectives: [
              'Provides a platform for students to exhibit technical, design, fabrication, presentation, and communication skills in automobile events.',
            ],
          ),
          buildForumCard(
            title: 'INSTITUTE OF INDIAN FOUNDRYMEN (IIF)-JSSATEB',
            description: 'Established in 1950, IIF promotes education, research, training, and development in the Indian foundry industry. Headquartered in Kolkata, IIF serves via 26 chapters under 4 regional offices, and is a member of World Foundrymen Organisation (WFO) and CII.',
            objectives: [
              'Visit Industries and interact with industrialists.',
              'Invite experts from industries for guest lectures, technical talks, and interactions.',
              'Undergo curriculum-aligned internship training.',
              'Conduct workshops, seminars, and project work for placement opportunities.',
              'Support foundry-related courses in educational institutions.',
              'Attend talks & exhibitions organized by IIF at reputed venues.',
            ],
          ),
          buildForumCard(
            title: 'FLUID POWER SOCIETY OF INDIA (FPSI)',
            description: 'FPSI (https://www.fpsindia.net/about-us) is a non-profit professional body promoting Fluid Power (Hydraulics and Pneumatics) knowledge. FPSI conducts technical talks, industrial visits, webinars, project contests, and publishes the quarterly magazine "Fluid Power".',
            objectives: [
              'Create awareness on developing skills in the area of Fluid Power.',
              'Recognize Industry – Academia link as a unifying activity.',
              'Disseminate the tremendous potential of the fluid power industry to young engineers.',
            ],
          ),
          const SizedBox(height: 8),
          _buildPdfCard('Activities Conducted under Department Forum', 'https://jssateb.ac.in/assets/images/mechanical/Department-forum-Activites.pdf'),
        ],
      ),
    );
  }

  // 10. RESEARCH INITIATIVES
  Widget _buildResearchSection() {
    return _buildSectionCard(
      title: 'RESEARCH INITIATIVES',
      icon: Icons.biotech_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'The Department is recognized as a Research Center by Visvesvaraya Technological University (VTU), Belagavi, in the year 2011-12. Ph.D. and M.Sc. Engg (by Research) programs (Full Time / Part Time) are offered in various specializations. Students and research scholars are encouraged to take up interdisciplinary research in domains like materials science, composite materials, thermal engineering, Total Quality Management, and engineering management. Ten faculty members are guiding research scholars for Ph.D.',
          ),
          const SizedBox(height: 12),
          _buildResearchHighlight(
            icon: Icons.monetization_on_rounded,
            title: 'Funded Projects',
            description: 'Faculty members carry out active research with funding sanctioned from agencies like AICTE (MODROB, SPICES, ATAL) to encourage research workshops.',
          ),
          _buildResearchHighlight(
            icon: Icons.people_alt_rounded,
            title: 'Research Scholars',
            description: 'Both internal and external research scholars have registered for Ph.D. under the VTU Research Centre with regular open seminars to assess progress.',
          ),
          _buildResearchHighlight(
            icon: Icons.work_rounded,
            title: 'Consultancy',
            description: 'The department undertakes consultancy work and services from government and private organizations alongside regular academic activities.',
          ),
          _buildResearchHighlight(
            icon: Icons.menu_book_rounded,
            title: 'Publications',
            description: 'Faculties actively publish research papers in indexed National and International journals and conferences.',
          ),
          _buildResearchHighlight(
            icon: Icons.handshake_rounded,
            title: 'Industry Institute Interaction',
            description: 'Organizes industry visits, expert talks, and MoUs with Toyota Kirloskar, ACE Micromatic, Medini, and GTTC to enrich student knowledge.',
          ),
          _buildResearchHighlight(
            icon: Icons.school_rounded,
            title: 'Faculty Pursuing Ph.D.',
            description: 'Seven faculty members are registered and currently pursuing their Ph.D. under VTU.',
          ),
          const SizedBox(height: 14),
          const Text('Research Guides and Areas Available for Ph.D Programs:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {0: FixedColumnWidth(35), 1: FlexColumnWidth(1.2), 2: FlexColumnWidth(1.8)},
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('Research Guide', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Area of Specialization', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
              for (var guide in [
                ['1', 'Dr. Bhimasen Soragaon', 'Production / Operations Management'],
                ['2', 'Dr. B.V Raghavendra', 'Operations Management'],
                ['3', 'Dr. M.Mruthunjaya', 'Composite Materials'],
                ['4', 'Dr. Prashanth B.G', 'Thermo Acoustic Refrigeration'],
                ['5', 'Dr. Anil Kumar.K.S', 'Friction Stir Welding and Processing'],
                ['6', 'Mr. Nagaraja. T.K.', 'Composite Materials'],
                ['7', 'Mr. Kousik.S.', 'Machine Design'],
                ['8', 'Dr. Srikantamurthy. J.S', 'Production, Manufacturing'],
                ['9', 'Dr. Venkatesh B.N', 'Manufacturing Science and Engineering'],
                ['10', 'Dr. Devappa', 'Machine Design'],
                ['11', 'Dr. G.M.Swamy', 'Maintenance Engineering'],
                ['12', 'Dr. Siddappa.P.N', 'Composite Materials'],
                ['13', 'Dr. Umamaheshwar Hebbal', 'Nano Fluids'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[1], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(guide[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Industry Institute Interaction (Signed MoUs):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 6),
          _buildTextContent(
            '1. Medini Bengaluru\n\n'
            '2. Toyota Kirloskar Motor Private Limited\n\n'
            '3. ACE Micromatic Machine Tools Groups\n\n'
            '4. Govt. Tool Room and Training Centre, Bengaluru',
          ),
          const SizedBox(height: 14),
          const Text('Funded Research Details:', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FlexColumnWidth(2),
                  2: FixedColumnWidth(110),
                  3: FixedColumnWidth(80),
                  4: FixedColumnWidth(100),
                  5: FixedColumnWidth(85),
                  6: FixedColumnWidth(75),
                  7: FixedColumnWidth(85),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Project Title', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Principal Investigator', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Duration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Funding Agency', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Amount', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('Action', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('Date of Sanction', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  for (var proj in [
                    ['1', 'Design & Development of a Formula Car for FFS India - 2021', 'Dr. Gowreesh S S', '1 Year', 'AICTE (SPICES)', '1,00,000/-', 'On-going', '25-03-21'],
                    ['2', 'FDP on 3D Printing & Design', 'Dr. Bhimasen Soragaon', '-', 'AICTE (ATAL)', '93,000/-', 'Completed', '27-12-20'],
                    ['3', 'Up-gradation of design laboratory to conduct research studies and industrial consultancy in mechanical vibration.', 'Dr. Bhimasen Soragaon', '2 Years', 'AICTE-MODROB', '11,03,000/-', 'On-going', '14-12-19'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.3))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[4], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[5], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark))),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            proj[6],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: proj[6] == 'Completed' ? Colors.green : Colors.orange.shade800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Padding(padding: const EdgeInsets.all(8), child: Text(proj[7], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Research Scholars Pursuing Ph.D. under JSSATEB VTU Research Centre', 'https://jssateb.ac.in/assets/images/mechanical/Research-scholars-Pursuing-Ph.D-MEDEPT.pdf'),
          _buildPdfCard('Ph.D. Awarded by VTU to Research Scholars', 'https://jssateb.ac.in/assets/images/mechanical/Ph.D.-Awarded-ME.pdf'),
        ],
      ),
    );
  }

  // 11. PLACEMENTS
  Widget _buildPlacementsSection() {
    return _buildSectionCard(
      title: 'PLACEMENTS',
      icon: Icons.trending_up_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent(
            'The department organizes placement training programs in both soft skills and domain specific skills. Many of the students are placed in companies like Accenture, TCS, Infosys, Wipro, Tech Mahindra, Mindtree with good salary packages.',
          ),
          const SizedBox(height: 14),
          const Text('Placement Statistics (Year Wise):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(160),
                  1: FixedColumnWidth(75),
                  2: FixedColumnWidth(75),
                  3: FixedColumnWidth(75),
                  4: FixedColumnWidth(75),
                  5: FixedColumnWidth(75),
                  6: FixedColumnWidth(75),
                  7: FixedColumnWidth(75),
                  8: FixedColumnWidth(75),
                  9: FixedColumnWidth(75),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('Particulars', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('2024-25', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2023-24', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2022-23', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2021-22', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2020-21', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2019-20', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2018-19', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2017-18', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('2016-17', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['34', '39', '146', '179', '121', '122', '110', '119', '72'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('No of students placed', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['06', '03', '50', '45', '47', '48', '32', '38', '38'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      const Padding(padding: EdgeInsets.all(8), child: Text('Higher studies', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon))),
                      for (var val in ['-', '-', '01', '01', '09', '09', '09', '01', '07'])
                        Padding(padding: const EdgeInsets.all(8), child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.textDark), textAlign: TextAlign.center)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Placement Details (Year Wise)', 'https://jssateb.ac.in/assets/images/mechanical/Placement-Details(Year-Wise)1.pdf'),
        ],
      ),
    );
  }

  // 12. EXTRA-CURRICULAR ACTIVITIES
  Widget _buildExtraCurricularSection() {
    return _buildSectionCard(
      title: 'EXTRA-CURRICULAR ACTIVITIES',
      icon: Icons.sports_esports_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Students of Mechanical Engineering department have excelled in Extra-curricular activities also. They have participated and won prizes in many inter-college and university levels. They have represented university in various events. The list of activities listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Extra-Curricular Activities', 'https://jssateb.ac.in/assets/images/mechanical/Extra-curricular.pdf'),
        ],
      ),
    );
  }

  // 13. EVENTS AND SEMINARS / WORKSHOPS
  Widget _buildEventsSection() {
    return _buildSectionCard(
      title: 'EVENTS AND SEMINARS / WORKSHOPS',
      icon: Icons.calendar_today_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Many co-curricular activities like student development programs, workshops, seminars are being organized to augment the curriculum delivery and to give exposure in state-of-the-art topics & technologies. This also helps the students to develop interpersonal skills, communication skills, team building & leadership, societal and environmental concern.'),
          const SizedBox(height: 14),
          const Text('Events conducted by the department (2020-21):', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 700),
              child: Table(
                border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
                columnWidths: const {
                  0: FixedColumnWidth(35),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(1.8),
                  3: FixedColumnWidth(95),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text('EVENT NAME', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('RESOURCE PERSON', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(8), child: Text('DATE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                    ],
                  ),
                  for (var ev in [
                    ['1', '3D Point Cloud to 3D Printable Objects (Invited talk, online)', 'Dr. H R Mahadevaswamy, Joint Director-TED, JSSMVP, Mysuru', '29-04-2021'],
                    ['2', 'Women in Armed Forces (Invited talk)', 'Ms. Dipti B Koshti (2009 batch alumnus), Squadron Leader, Indian Air Force', '30-03-2021'],
                    ['3', 'Opportunities for Higher studies in USA (Invited talk, online)', 'Mr. Rajesh Raghavan (2016 batch alumnus)', '07-11-2020'],
                    ['4', 'Life in Defence Services (Invited talk)', 'Mr. R J Pradeep (2008 batch alumnus), Squadron Leader, Indian Air Force', '08-03-2021'],
                    ['5', 'Building Research Ecosystem (BRES) in JSS Technical Institutions (Workshop, online & offline)', 'Dr. B Suresh; Dr. Siddaramaiah, Dr. H R Mahadevaswamy, Mr. Mahesh Pandit', '02-03-2021'],
                  ])
                    TableRow(
                      decoration: const BoxDecoration(color: Colors.white),
                      children: [
                        Padding(padding: const EdgeInsets.all(8), child: Text(ev[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ev[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ev[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark, height: 1.25))),
                        Padding(padding: const EdgeInsets.all(8), child: Text(ev[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark), textAlign: TextAlign.center)),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Events & Seminars / Workshops', 'https://jssateb.ac.in/assets/images/mechanical/Events-and-seminar.pdf'),
        ],
      ),
    );
  }

  // 14. INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING
  Widget _buildInnovationsSection() {
    return _buildSectionCard(
      title: 'INNOVATIONS BY THE FACULTY IN TEACHING & LEARNING',
      icon: Icons.lightbulb_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FixedColumnWidth(35),
              1: FlexColumnWidth(2.5),
              2: FlexColumnWidth(1.5),
              3: FixedColumnWidth(110),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('#', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('Innovative Methods', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Course', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                  Padding(padding: EdgeInsets.all(8), child: Text('Code', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                ],
              ),
              for (var inn in [
                ['1', 'JIGSAW', 'Engg. Graphics', '15EGDL1'],
                ['2', 'Demonstration of Hydraulic Circuits by simulation using FluidSIM software', 'Fluid Power Systems / Fluid Power Engg.', '15ME72 / 18ME55'],
                ['3', 'Discussion of the advanced tools (CFD) in finding numerical solutions to thermal problems using Fortran programming.', 'Energy Engineering', '15ME71'],
              ])
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[0], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[1], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: JSSColors.primaryMaroon, height: 1.3))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[2], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: JSSColors.textDark))),
                    Padding(padding: const EdgeInsets.all(8), child: Text(inn[3], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Innovations in TLP', 'https://jssateb.ac.in/assets/images/mechanical/me/Innovations-in-TLPF.pdf'),
        ],
      ),
    );
  }

  // 15. DISTINGUISHED ALUMNI
  Widget _buildAlumniSection() {
    return _buildSectionCard(
      title: 'DISTINGUISHED ALUMNI',
      icon: Icons.school_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Department of ME has a good alumni base of 1000+. Many of them professionally accomplished and contributed remarkably in professional, entrepreneurial and research segments. They are helping the alma mater by providing technical assistance, training, technical talks, internships and placements. Some of the distinguished alumni are listed here.'),
          const SizedBox(height: 12),
          _buildPdfCard('Distinguished Alumni', 'https://jssateb.ac.in/assets/images/mechanical/Distinguished-alumni%202026.pdf'),
        ],
      ),
    );
  }

  // 16. CONTENT BEYOND SYLLABUS & GAP COVERED
  Widget _buildGapSection() {
    return _buildSectionCard(
      title: 'CONTENT BEYOND SYLLABUS & GAP COVERED',
      icon: Icons.menu_book_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPdfCard('Content Beyond Syllabus & GAP Covered', 'https://jssateb.ac.in/assets/images/mechanical/content%20beyond%20syllabus%20&%20gap%20covered1.pdf'),
        ],
      ),
    );
  }

  // 17. PUBLICATIONS
  Widget _buildPublicationsSection() {
    return _buildSectionCard(
      title: 'PUBLICATIONS',
      icon: Icons.article_rounded,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextContent('Faculty members and research scholars undertake research work along with their regular teaching workload. They have published around 150+ Articles in Journals / Conferences. Some of the quality publications are listed here.'),
          const SizedBox(height: 14),
          const Text(
            'Papers published in last Ten years:',
            style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Table(
            border: TableBorder.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4), width: 1),
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: JSSColors.primaryMaroon),
                children: [
                  Padding(padding: EdgeInsets.all(8), child: Text('International Journals', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('International Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Padding(padding: EdgeInsets.all(8), child: Text('National Conferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                ],
              ),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  const Padding(padding: EdgeInsets.all(12), child: Text('176', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('36', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                  const Padding(padding: EdgeInsets.all(12), child: Text('04', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: JSSColors.primaryMaroon), textAlign: TextAlign.center)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildPdfCard('Publications Details', 'https://jssateb.ac.in/assets/images/mechanical/publications.pdf'),
        ],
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
          'Mechanical Engineering',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 15,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Top Banner Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [JSSColors.primaryMaroon, JSSColors.deepMaroon],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: JSSColors.goldenAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: JSSColors.goldenAccent),
                        ),
                        child: const Icon(Icons.precision_manufacturing_rounded, color: JSSColors.goldenAccent, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Mechanical Engineering',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'JSSATEB • Block A • UG Program',
                              style: TextStyle(
                                color: JSSColors.goldenAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_rounded, color: JSSColors.goldenAccent, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'UG Program - NBA Accredited for 01.07.2020 to 30.06.2023 (Previous: 2017) | NAAC A+ Grade',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Featured Image Card (Block A)
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _openImageViewer(context, 'assets/images/physicsimg', 'Mechanical Engineering Dept - Block A'),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildRobustImage('assets/images/physicsimg'),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Block A • Mechanical Dept',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // HOD Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 74,
                        height: 74,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                          border: Border.all(color: JSSColors.goldenAccent, width: 2),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/images/hod_mech.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.0, -0.4),
                          errorBuilder: (context, error, stackTrace) => Image.asset(
                            'assets/images/hod_mech.png',
                            fit: BoxFit.cover,
                            alignment: const Alignment(0.0, -0.4),
                            errorBuilder: (context, err1, st1) => Image.asset(
                              'assets/images/hod_cse.jpg',
                              fit: BoxFit.cover,
                              alignment: const Alignment(0.0, -0.4),
                              errorBuilder: (context, err, st) => const Icon(
                                Icons.person_rounded,
                                size: 38,
                                color: JSSColors.primaryMaroon,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: JSSColors.goldenAccent.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Message From HOD',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Dr. Anil Kumar. K.S.',
                              style: TextStyle(
                                color: JSSColors.primaryMaroon,
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Assistant Professor & Head',
                              style: TextStyle(
                                color: JSSColors.textMuted,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8F3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.email_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('hodme@jssateb.ac.in', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: const [
                            Icon(Icons.phone_rounded, size: 14, color: JSSColors.primaryMaroon),
                            SizedBox(width: 8),
                            Text('+91-9741207020', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: JSSColors.textDark)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“It is my pleasure to welcome you all to one of the core engineering disciplines, Mechanical Engineering. I am sure that you will come up with flying colors at the end of your four years journey in this institute. I have an appeal to you all; do not just stick to the readymade model of ‘classroom learning-examinations-results’. During this four-year journey, bring some changes in yourself by continuously learning new things and the avenues for the same are wide open these days. Undergo additional free courses (MOOC’s) at NPTEL, Coursera, Unacademy, Udemy, LinkedIn, etc., and attend as many industrial internships as possible, equip yourself with new age technologies such as AI, ML, IIoT, Robotics, etc. and involve yourself in various student related competitive events. Be guided and motivated by your mentors in all these endeavors. The Department is always there to help you out. At the end of four years, you need not hunt for a job, instead, jobs will hunt for you.”',
                    style: TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 12.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Department Overview Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.info_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Department Overview',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Established in the year 2004, offering B.E. program in Mechanical Engineering with an intake of 60 students.\n\n'
                    '• Recognized as a Research Center by Visvesvaraya Technological University (VTU), Belagavi for pursuing M.Sc. Engg. (by Research) and Ph.D. (Part-time / Full-time).\n\n'
                    '• Re-accredited for 3 years by National Board of Accreditation (NBA), under Tier-II (According to Washington Accord) w.e.f. 01.08.2020 to 30.06.2023.\n\n'
                    '• Established Centre of Excellence with M/s. Toyota Kirloskar Motors Pvt. Ltd., Bengaluru, and M/s. ACE Micromatics Ltd., Bengaluru for modern hands-on technical training.\n\n'
                    '• Institute obtained NAAC A+ grade in November 2022.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.5, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Vision & Mission Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.6)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.visibility_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'VISION',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Be amongst the top Mechanical Engineering Department in the region by sculpting competent engineers through education and research.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      Icon(Icons.flag_rounded, color: JSSColors.primaryMaroon, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'MISSION',
                        style: TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1. Build strong foundation in Mechanical Engineering domain complemented with interdisciplinary skills.\n\n'
                    '2. Develop state-of-the-art facilities with emphasis on industry interaction, consultancy, research and innovation.\n\n'
                    '3. Enable to seek professional employment, pursue higher studies and promote entrepreneurship.',
                    style: TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Department Sub-Sections & Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
              ),
            ),
            const SizedBox(height: 8),

            // 17 Sub-Sections
            _buildPeoSection(),
            _buildPsoSection(),
            _buildDabSection(),
            _buildInfrastructureSection(),
            _buildFacultySection(),
            _buildTechnicalStaffSection(),
            _buildSupportingStaffSection(),
            _buildFdpSection(),
            _buildForumSection(),
            _buildResearchSection(),
            _buildPlacementsSection(),
            _buildExtraCurricularSection(),
            _buildEventsSection(),
            _buildInnovationsSection(),
            _buildAlumniSection(),
            _buildGapSection(),
            _buildPublicationsSection(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
