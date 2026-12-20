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
                      _buildAccordionSection(title: 'Events & Activities Conducted', icon: Icons.event_available_rounded, items: body.activities),
                      const SizedBox(height: 14),
                      _buildAccordionSection(title: 'Benefits', icon: Icons.star_rounded, items: body.benefits),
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
            final isHeading = item.startsWith('===') || item.isEmpty;
            if (isHeading) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  item,
                  style: const TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
              );
            }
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
        department: 'Electronics & Instrumentation Engineering',
        description: '• JSSATEB has Indian Society for Technical Education (ISTE) Forum and student members in Department of Electronics & Instrumentation Engineering coordinated by Mrs. Sowmya M S (Note: IETE Chapter details below).\n\n'
            '• IETE is the national apex body of Professional Engineers devoted to the advancement of Electronics, Telecommunications, IT and allied areas.\n\n'
            '• IETE serves more than 1,25,000 members both individual and industrial organizations through its 63 centers spread all over India including one abroad.\n\n'
            '• The main objective of IETE is to organize conferences, symposia, workshops and brainstorming sessions involving concerned professionals, students, industry and associations for the advancement of Electronics and Telecommunication Engineering, Information Technology, Computer Science and allied subjects.',
        objectives: [
          'To plan and organize technical programmes and activities, such as, special lectures, workshops, seminars, symposia, exhibitions etc. for the benefit of student members on a regular basis.',
          'To provide a common platform for the student members to exchange ideas and information on topics of their interest e.g. curriculum, employment / higher educational opportunities, emerging trends, new development etc.',
          'To facilitate technical visits / practical training / project work / employment, of the student members in R&D laboratories, industries, academic institutions etc.',
          'To encourage team work and the spirit of self-reliance among the student members.',
          'To serve as a focal point at the institution on all aspects of professional development of the student members.',
        ],
        activities: [
          '=== Academic Year 2019 – 2020 ===',
          '1. Webinar on “The world of Circuit Simulation” – Dr. Pramod K B Rangaiah, Researcher, Dept. of Eng. Sciences, Uppsala Universitet, Sweden (04/07/2020)',
          '2. Webinar on “Embedded Skill Development” – Mr. Javad Baig D, Embedded Engineer, Edgate Technologies Pvt Ltd, Bengaluru (02/07/2020)',
          '3. Webinar on “VLSI Standard Cell Design” – Mr. Gadila Prashanth Reddy, Functional Safety Engineer, Intel Technology, Bengaluru (01/02/2020)',
          '4. Webinar on “Geo-Spatial Technology applications” – Dr. S Rama Subramoniam, Scientist, Regional Remote Sensing Center-South, NRSC, ISRO, Bengaluru (03/06/2020)',
          '5. Webinar on “E-Mobility Roadmap” – Mr. P. Arjun Raj, Technical committee member in imperial society of innovative Engineers (13/06/2020)',
          '6. Webinar on “Data Science Innovations” – Mr. Chetan Shetty, Lead Data Scientist, HCL Technologies & Mrs. Sowmya B J, Assistant Professor, MSRIT (13/06/2020)',
          '7. Webinar on “Internet Of Things” – Mr. Mohan H M, Educational Technical Evangelist / Researcher (12/06/2020)',
          '8. Webinar on “5G Technologies” – Mr. Pramod Naik & Mr. Parameshwara Naik L, Directors, Agimus Technologies Pvt. Ltd., Bengaluru (11/06/2020)',
          '9. Webinar “IPR and Patent Filing” – Dr. Dinesh K Anvekar, Professor & Director of ECE R&D, Sapthagiri College of Engineering, Bengaluru (10/06/2020)',
          '10. Technical Seminar on “Employability & Integrated Skill Development Program” – Mr. Nandakumar, MD, Sadhana Engineering (20/02/2020)',
          '11. Technical Seminar on “IC Fabrication-Process & Material” – Dr. S B Bhanu Prashanth, Professor, BMSCE (08/11/2019)',
          '12. Technical Seminar on “Types of Industry and Job Market for Engineers” – Mr. Pradeep Kumar B K, Technical Manager, Netta Tech (22/10/2019)',
          '13. Technical Seminar on “Bridge the gap between Institution and Industry” – Mr. Srinivas & Mr. Aswath Narayan Bhargava (11/10/2019)',
          '14. Technical Seminar on “Entrepreneur is Born or Made” – Dr. M. S. Rangaraju, Prof. & Head, Dept. of MBA, JSSATEB (27/09/2019)',
          '15. Technical Seminar on “Entrepreneur is Born or Made” – Dr. K. Rajanna, Hon. Prof., Dept. of Instrumentation & Applied Physics, IISc (25/09/2019)',
          '',
          '=== Academic Year 2018 – 2019 ===',
          '1. Technical Seminar on “Industrial & Process Automation solution, PLC, SCADA & HMI” – Mr. Venugopal, Senior Manager, Venjay Institute of Automation (09/04/2019)',
          '2. Technical Seminar on “MATLAB/Simulink modern tool for Project Based Learning” – Dr. B.G. Shivaleelavathi, Professor, JSSATEB (01/04/2019)',
          '3. Technical Seminar on “LabVIEW and its Applications in Core Engineering” – Mr. Sunil Kumar V, Managing Director, VI Solutions (22/03/2019)',
          '4. Technical Seminar on “Workshop & internship on IOT and Embedded Systems” – Mr. Manoj Kumar & team, Senior Application Engineer, Digital Shark Technology (18/03/2019)',
          '5. Technical Seminar on “Dive into World of Embedded and Software” – Mr. Prashanth Kumar T L & Mr. Janardhan, Bidmas Pvt. Ltd (16/03/2019)',
          '6. Technical Seminar on “GATE Awareness & National Engineering Challenge-1” – Mr. Sanjeev Kumar & team, The GATE Academy (14/02/2019)',
          '',
          '=== Academic Year 2017 – 2018 ===',
          '1. Technical Seminar on “Embedded Systems and their advancement” – Mr. Siddesh, CTO, Openapps, Bengaluru (10/03/2018)',
          '2. Seminar on “Strategies for Civil Services Examinations” – Ms. Savitri Krishnamurthy, Chief IAS Mentor, Clenten IAS (17/02/2018)',
          '3. Technical seminar on “Power systems using Power Electronic Devices” – Dr. H.V. Manjunath, Professor, Dept. of ECE, DSCE (07/11/2017)',
          '4. Technical seminar on “Emerging Trends in Process Automation” – Mr. Vinay Raj, Training Manager, YOKOGAWA India Ltd. (14/10/2017)',
        ],
        benefits: [
          'Regular interaction with IETE Centres in the region and support from IETE Corporate members, R&D laboratories, and industries in technical programmes of the Forum.',
          'Improvement in the quality of students pursuing the courses and increase in their employment potential.',
        ],
        representatives: [
          {'role': 'Coordinator', 'name': 'Mrs. Sowmya M S', 'dept': 'E&IE (Assistant Professor)'},
        ],
        pdfResources: [
          {'title': 'IETE Forum Brochure & Activities (PDF)', 'url': 'assets/pdf/ieee_brochure.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iste',
        name: 'ISTE',
        code: 'Indian Society for Technical Education',
        department: 'All Engineering Departments',
        description: '• The ISTE chapter at JSSATEB provides quality training programs to faculty and students to update their technical knowledge, pedagogical skills, and professional ethics.',
        objectives: [
          'Provide guidance for professional development and career progression of engineering students.',
          'Promote outcome-based education (OBE) and effective teaching-learning methodologies.',
        ],
        activities: [
          'Faculty development programs (FDPs) and student technical symposiums.',
          'Aptitude training, mock interviews, and personality development bootcamps.',
        ],
        benefits: [
          'Access to ISTE national journals and educational newsletters.',
          'Subsidized registration for national technical conventions and seminars.',
        ],
        representatives: [
          {'role': 'Chapter Chairman', 'name': 'Dr. B. Suresh', 'dept': 'ME'},
          {'role': 'Coordinator', 'name': 'Prof. Raghavendra Murthy', 'dept': 'ISE'},
        ],
        pdfResources: [
          {'title': 'ISTE Chapter Overview (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'fpsi',
        name: 'FPSI',
        code: 'Fluid Power Society of India',
        department: 'Mechanical & Automation Engineering',
        description: '• The Fluid Power Society of India (FPSI) chapter promotes pneumatics, hydraulics, and fluid power automation technologies among mechanical and automation engineering students.',
        objectives: [
          'Promote fluid power automation education and industrial pneumatics.',
          'Encourage hydraulic circuit design and mechatronic integration.',
        ],
        activities: [
          'Pneumatic automation training sessions and electro-hydraulic lab training.',
          'Industrial automation exhibitions and expert technical lectures.',
        ],
        benefits: [
          'FPSI student chapter benefits and specialized training certifications.',
          'Exposure to industrial automation leaders and fluid power manufacturers.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Suresh Kumar', 'dept': 'Mechanical'},
          {'role': 'Student Lead', 'name': 'FPSI Chapter Team', 'dept': 'Mechanical'},
        ],
        pdfResources: [
          {'title': 'FPSI Chapter Brochure (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'isoi',
        name: 'ISOI',
        code: 'Instrument Society of India',
        department: 'Electronics & Instrumentation Engineering',
        description: '• The Instrument Society of India (ISOI) chapter advances instrumentation and control engineering through specialized workshops, sensor interfacing, and hardware design.',
        objectives: [
          'Promote instrumentation and sensor technology education.',
          'Encourage embedded measurement systems and industrial automation projects.',
        ],
        activities: [
          'Sensor interfacing workshops and microcontroller programming bootcamps.',
          'Instrumentation design contests and project exhibitions.',
        ],
        benefits: [
          'ISOI journal access and technical publication opportunities.',
          'Networking with instrumentation R&D specialists.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Mamatha S.', 'dept': 'EIE'},
          {'role': 'Student Chair', 'name': 'ISOI Chapter Lead', 'dept': 'EIE'},
        ],
        pdfResources: [
          {'title': 'ISOI Chapter Report (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'iiie',
        name: 'IIIE',
        code: 'Indian Institution of Industrial Engineering',
        department: 'Industrial Engineering & Management',
        description: '• The IIIE chapter focuses on industrial engineering, operations research, supply chain optimization, plant layout design, and ergonomics.',
        objectives: [
          'Advance industrial engineering practices and productivity management.',
          'Promote operations management research and industrial efficiency.',
        ],
        activities: [
          'Supply chain optimization seminars and work study workshops.',
          'Lean manufacturing and Six Sigma green belt awareness sessions.',
        ],
        benefits: [
          'IIIE student membership and professional magazine subscription.',
          'Operations management certification avenues.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. T. S. Nanjundeswaraswamy', 'dept': 'IEM'},
          {'role': 'Student President', 'name': 'IIIE Chapter Lead', 'dept': 'IEM'},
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
        description: '• The ACCE student chapter connects civil engineering students with professional structural consultants, geotechnical engineers, and construction project managers.',
        objectives: [
          'Promote structural consulting best practices and innovative design.',
          'Encourage quality construction management and ethical engineering.',
        ],
        activities: [
          'Structural design seminars and software training (ETABS & STAAD.Pro).',
          'Site visits to high-rise construction projects and bridges.',
        ],
        benefits: [
          'ACCE student mentorship and professional interaction.',
          'Networking with senior practicing structural consultants.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. H. B. Nagaraj', 'dept': 'Civil'},
          {'role': 'Student Coordinator', 'name': 'ACCE Chapter Lead', 'dept': 'Civil'},
        ],
        pdfResources: [
          {'title': 'ACCE Chapter Report (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'ici',
        name: 'ICI',
        code: 'Indian Concrete Institute',
        department: 'Civil Engineering',
        description: '• The Indian Concrete Institute (ICI) student chapter promotes the advancement of concrete technology, construction materials testing, and durable structural engineering practices.',
        objectives: [
          'Disseminate knowledge regarding advanced concrete mix design and structural testing.',
          'Promote sustainable, green, and eco-friendly construction techniques.',
        ],
        activities: [
          'Non-destructive testing (NDT) workshops and material testing demonstrations.',
          'Technical paper competitions on green concrete and earthquake-resistant structures.',
        ],
        benefits: [
          'ICI student membership and professional journal subscription.',
          'Industrial exposure to RMC plants, testing labs, and construction sites.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Dr. Jagadish S.', 'dept': 'Civil'},
          {'role': 'Student Coordinator', 'name': 'ICI Chapter Lead', 'dept': 'Civil'},
        ],
        pdfResources: [
          {'title': 'ICI Chapter Brochure (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'qcfi',
        name: 'QCFI',
        code: 'Quality Circle Forum of India',
        department: 'Industrial Engineering & Management',
        description: '• The QCFI chapter promotes quality circles, total quality management (TQM), 5S workplace organization, Kaizen, and continuous organizational improvement.',
        objectives: [
          'Instill quality consciousness, problem-solving tools, and TQM principles.',
          'Promote 5S house-keeping, Kaizen, and waste reduction methodologies.',
        ],
        activities: [
          'Quality circle case study presentations and student conventions.',
          '5S workplace audit and lean manufacturing management workshops.',
        ],
        benefits: [
          'QCFI student certification programs and national convention exposure.',
          'Industrial quality management training and credentials.',
        ],
        representatives: [
          {'role': 'Faculty Advisor', 'name': 'Prof. Veeresh C. S.', 'dept': 'IEM'},
          {'role': 'Student Lead', 'name': 'QCFI Chapter Team', 'dept': 'IEM'},
        ],
        pdfResources: [
          {'title': 'QCFI Chapter Overview (PDF)', 'url': 'assets/pdf/professional_bodies_report.pdf'},
        ],
      ),
      ProfessionalBodyInfo(
        id: 'bai',
        name: 'Builders\' Association of India (BAI)',
        code: 'Builders\' Association of India Student Chapter',
        department: 'Civil Engineering',
        description: '• The Builders\' Association of India (BAI) student chapter represents construction contractors and civil engineering builders, fostering excellence in real estate and infrastructure development.',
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
