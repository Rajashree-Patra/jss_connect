import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class MouCompany {
  final String slNo;
  final String companyName;
  final String description;
  final String url;

  const MouCompany({
    required this.slNo,
    required this.companyName,
    required this.description,
    required this.url,
  });
}

class DepartmentMous {
  final String departmentName;
  final List<MouCompany> companies;

  const DepartmentMous({
    required this.departmentName,
    required this.companies,
  });
}

class JssCollaborationsScreen extends StatefulWidget {
  const JssCollaborationsScreen({super.key});

  @override
  State<JssCollaborationsScreen> createState() => _JssCollaborationsScreenState();
}

class _JssCollaborationsScreenState extends State<JssCollaborationsScreen> {
  final Set<String> _expandedDepartments = {};

  Future<void> _launchUrl(BuildContext context, String urlString) async {
    if (urlString.isEmpty || urlString == '#') return;
    final Uri uri = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open link: $urlString'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<String> actionPlan = [
      'Inviting industries for setting up competency centers in emerging technology areas.',
      'Identifying various avenues through which we can interact with local firms, businesses, and intermediaries in relation to research and innovative activity.',
      'Contacting companies and securing consultancy and research work.',
      'Having industry experts in college committees and advisory boards.',
      'Arranging guest lectures by experienced persons from industry.',
      'Organizing periodical workshops and seminars inviting corporate leaders to deliver lectures and interact.',
      'Facilitating industrial visits, expos, and exhibitions for students and faculty.',
      'Conducting panel discussions and CEO interactions.',
    ];

    final List<DepartmentMous> deptMous = [
      DepartmentMous(
        departmentName: 'Computer Science and Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'Amphisoft Technologies Pvt. Ltd.', description: 'To facilitate with a set of technology enabled active learning.', url: 'http://amphisoft.in'),
          MouCompany(slNo: '2', companyName: 'Webtrigon Technologies Pvt. Ltd.', description: 'For counseling career advice for students and ensure about their chosen career.', url: 'https://webtrigon.com'),
          MouCompany(slNo: '3', companyName: 'Technohunt.Net', description: 'To implement and maintain G-suite service for education.', url: 'http://technohunt.net'),
          MouCompany(slNo: '4', companyName: 'Eagle Edutech', description: 'For internship and seminars.', url: 'https://www.sookshmas.com'),
          MouCompany(slNo: '5', companyName: 'Step-2 Promote Pvt. Ltd.', description: 'To organize joint seminars/workshops and events to promote entrepreneurship and incubation.', url: 'https://www.csquareeducation.com'),
          MouCompany(slNo: '6', companyName: 'NextGen Labs', description: 'To carry out joint research activities in Bioinformatics, Machine Learning, and Data Science.', url: 'http://nextgenlabs.io'),
          MouCompany(slNo: '7', companyName: 'Gigsy', description: 'To organize workshops and seminars to promote better life skills among students.', url: 'https://gigsy.in'),
          MouCompany(slNo: '8', companyName: 'Agent Tech.', description: 'To provide workshops / hands-on training in Wireless Automation, Surveillance, and IoT applications.', url: 'https://www.agenttech.org'),
          MouCompany(slNo: '9', companyName: 'C square Education', description: 'To make students industry ready in Digital Marketing and Web Development.', url: 'https://www.csquareeducation.com'),
          MouCompany(slNo: '10', companyName: 'Manleo Designs', description: 'To provide hands-on training in Office Automation and IoT Applications.', url: 'https://www.manleo.com'),
          MouCompany(slNo: '11', companyName: 'Qualitas Technologies Pvt. Ltd.', description: 'Collaboration in Machine Vision System, Image Processing, Deep Learning, and Hyper Spectral Image processing.', url: 'https://qualitastech.com'),
          MouCompany(slNo: '12', companyName: 'Cognerate solutions', description: 'To facilitate R&D in Creative Design, Rapid Development, Predictive Analytics, and Launch services.', url: 'https://www.cognerate.ai'),
          MouCompany(slNo: '13', companyName: 'Global Cyber security response team Pvt. Ltd.', description: 'Skill development in cyberspace technologies through workshops, trainings, seminars, and FDPs.', url: 'https://gocybex.com'),
          MouCompany(slNo: '14', companyName: 'Prinston Smart Engineers', description: 'To work in the area of Web development, Mobile Applications, and Security.', url: 'https://prinstonsmart.com'),
          MouCompany(slNo: '15', companyName: 'Tequed Labs Pvt. Ltd.', description: 'Collaboration in Machine Learning, AI, Data Science, IoT, Cyber Security, 3D printing, Robotics, and AR & VR.', url: 'https://www.tequedlabs.com/'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Information Science and Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'Techno Serve India', description: 'To organize training programs for final year students.', url: 'https://www.technoserve.org'),
          MouCompany(slNo: '2', companyName: 'HED Experts Pvt. Ltd.', description: 'To organize joint seminars/workshops and events to promote entrepreneurship and incubation.', url: 'https://www.xceleratesolutions.com'),
          MouCompany(slNo: '3', companyName: 'M/s Juniper Networks India Pvt. Ltd.', description: 'To provide workshops / hands-on training in network and operating systems.', url: 'www.juniper.net/academicalliance'),
          MouCompany(slNo: '4', companyName: 'M/S Dreamcypher', description: 'To organize workshops and seminars to promote better life skills among students.', url: 'www.dreamcypher.in'),
          MouCompany(slNo: '5', companyName: 'M/s Aqua – Cap Software consultancy services Pvt. Ltd.', description: 'To organize workshops and seminars to promote better life skills among students.', url: 'http://www.avetoconsulting.com'),
          MouCompany(slNo: '6', companyName: 'M/s VAGI Data Systems', description: 'To organize workshops and seminars to promote better life skills among students.', url: 'www.vagiindia.com'),
          MouCompany(slNo: '7', companyName: 'M/s Zysk Technologies', description: 'Skill development in cyberspace technologies through workshops, trainings, seminars, and FDPs.', url: 'contact@zysk.in'),
          MouCompany(slNo: '8', companyName: 'M/s Cloud Mpower Technologies', description: 'To organize workshops and seminars to promote better life skills among students.', url: 'info@cloudmpower.com'),
          MouCompany(slNo: '9', companyName: 'Rx Digi Health Platform Pvt. Ltd.', description: 'To provide workshops / hands-on training in the area of Healthcare.', url: 'http://www.digihealthplatform.com'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Electronics and Communication Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'M/s Digital Shark Technology', description: 'To establish TI Innovation Lab in ECE Department, provide expert support, conduct consulting activity, and train JSSATEB engineers free of cost.', url: 'http://www.digitalshark.in'),
          MouCompany(slNo: '2', companyName: 'M/s Apsis Solutions', description: 'To train students for industry requirements and organize PIC certification and Robotics workshops.', url: 'http://www.apsis-solutions.com'),
          MouCompany(slNo: '3', companyName: 'Renalyx Pvt. Ltd.', description: 'To train students for industry requirements and carry out industry-standard projects.', url: 'https://www.renalyx.com'),
          MouCompany(slNo: '4', companyName: 'FICE Vodafone', description: 'To train students on current cutting-edge technologies.', url: 'https://futureskills.live'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Mechanical Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'M/s Swamy Design Solutions PVT. LTD.', description: 'To provide specialized software training to students.', url: 'https://www.indiamart.com/swamy-design-solu/aboutus.html'),
          MouCompany(slNo: '2', companyName: 'M/s Apex Auto Ltd.', description: 'To provide industrial visits and exposure to students.', url: 'http://apexautoltd.com'),
          MouCompany(slNo: '3', companyName: 'M/s ACE Micromatic Group', description: 'To provide industrial visits and advanced manufacturing exposure to students.', url: 'https://www.acemicromatic.net'),
          MouCompany(slNo: '4', companyName: 'ACE Micromatic Charitable Trust', description: 'Educational trust collaboration for skill enhancement.', url: 'https://www.acemicromatic.net'),
          MouCompany(slNo: '5', companyName: 'Toyota Kirloskar Motor Pvt. Ltd.', description: 'To provide live demonstrations of IC Engines to students.', url: 'https://www.toyotabharat.com'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Industrial Engineering and Management',
        companies: [
          MouCompany(slNo: '1', companyName: 'M/s. Ace Multi Axes Systems Ltd.', description: 'For student training, project execution, industrial visits, and internships.', url: 'https://www.acemultiaxes.com'),
          MouCompany(slNo: '2', companyName: 'M/s. PEACH Engineering Pvt. Ltd.', description: 'Exchange of faculty and staff members for research and collaborative activities.', url: 'https://www.zaubacorp.com'),
          MouCompany(slNo: '3', companyName: 'M/s. ENSPAR Energy Solutions Pvt. Ltd.', description: 'For student training and industrial project execution.', url: 'https://www.enspar.com'),
          MouCompany(slNo: '4', companyName: 'M/s. Egg Heads Education Pvt. Ltd.', description: 'For student training, project execution, consultancy, and internships.', url: 'https://eggheadsedu.com'),
          MouCompany(slNo: '5', companyName: 'M/s. Wonder Blues Pvt. Ltd.', description: 'For industrial visits, training, projects, internships, and faculty research exchange.', url: 'https://www.fundoodata.com'),
          MouCompany(slNo: '6', companyName: 'M/s. Kern-Liebers (India) Pvt. Ltd.', description: 'For student and faculty industrial visits and student internships.', url: 'https://www.kern-liebers.in/en/contact'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Electronics and Instrumentation Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'M/s. Bhuyantra Waste Management Pvt. Ltd.', description: 'For collaborative projects and research assistance.', url: 'https://www.bhuyantra.com'),
          MouCompany(slNo: '2', companyName: 'M/s. Digital Shark Technology Pvt. Ltd.', description: 'Texas Instruments University Program Partner, Bangalore, to facilitate innovation and research labs.', url: 'http://www.digitalshark.in'),
          MouCompany(slNo: '3', companyName: 'M/s. itie Knowledge Solutions', description: 'To conduct technical workshops, student seminars, and FDPs for faculty.', url: 'https://itie.in'),
          MouCompany(slNo: '4', companyName: 'M/s. Prolific Systems and Technologies Pvt. Ltd.', description: 'For conducting student internships, industry visits, and facilitating industry interaction.', url: 'http://www.prolifictraining.com'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Civil Engineering',
        companies: [
          MouCompany(slNo: '1', companyName: 'M/s Klarheit Valuers And Engineering Services Pvt. Ltd.', description: 'To provide internships, career placements, and conduct collaborative activities.', url: 'https://www.zaubacorp.com'),
          MouCompany(slNo: '2', companyName: 'M/s Clear water Dynamics Private Limited', description: 'To provide internships, career placements, and technical activities.', url: 'https://www.clearwaterdynamics.com'),
        ],
      ),
      DepartmentMous(
        departmentName: 'Chemistry Department',
        companies: [
          MouCompany(slNo: '1', companyName: 'JSS Medical College, Dept. of Dermatology, Mysuru', description: 'To provide advanced technical support to faculty and Ph.D. researchers of JSSATEB.', url: 'https://www.jssuni.edu.in'),
          MouCompany(slNo: '2', companyName: 'JSS College of Pharmacy, Dept. of Pharmacology, Mysuru', description: 'To provide technical support and research collaboration for faculty and Ph.D. students.', url: 'https://www.jssuni.edu.in'),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'JSS Collaborations & MOUs',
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
              'Industry-Institute Collaborations & MOUs',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Explore departmental academic partnerships, competency centers, research linkages, and active industry agreements.',
              style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            // Action Plan Card with Maroon Header Accent
            Container(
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
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    color: JSSColors.primaryMaroon,
                    child: Row(
                      children: const [
                        Icon(Icons.lightbulb_rounded, color: JSSColors.goldenAccent, size: 20),
                        SizedBox(width: 10),
                        Text(
                          'Action Plan for Industry Collaboration',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 14.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'From the last few years JSSATEB is aggressively moving in establishing Industry-Institute collaboration to foster practical knowledge among faculty and students. In this direction, JSSATEB has signed MOUs with many premier companies.',
                          style: TextStyle(color: JSSColors.textDark, fontSize: 13, height: 1.5, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 12),
                        ...actionPlan.map((point) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• ', style: TextStyle(color: JSSColors.goldenAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                                  Expanded(
                                    child: Text(
                                      point,
                                      style: const TextStyle(color: JSSColors.textDark, fontSize: 12.5, height: 1.4, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Department-wise MOUs & Partner Companies',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                color: JSSColors.primaryMaroon,
              ),
            ),
            const SizedBox(height: 10),
            // Department Cards
            ...deptMous.map((dept) {
              final isExpanded = _expandedDepartments.contains(dept.departmentName);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                clipBehavior: Clip.antiAlias,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (isExpanded) {
                          _expandedDepartments.remove(dept.departmentName);
                        } else {
                          _expandedDepartments.add(dept.departmentName);
                        }
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
                                ),
                                child: const Icon(Icons.apartment_rounded, color: JSSColors.primaryMaroon, size: 22),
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
                                      child: Text(
                                        '${dept.companies.length} Partner Companies',
                                        style: const TextStyle(
                                          color: JSSColors.primaryMaroon,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      dept.departmentName,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        color: JSSColors.primaryMaroon,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                                  color: JSSColors.primaryMaroon,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          if (isExpanded) ...[
                            const SizedBox(height: 14),
                            const Divider(color: JSSColors.goldenAccent, height: 1),
                            const SizedBox(height: 12),
                            ...dept.companies.map((comp) => Container(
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
                                            child: Text('Sl. ${comp.slNo}', style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 10)),
                                          ),
                                          const Spacer(),
                                          if (comp.url.isNotEmpty && comp.url != '#')
                                            InkWell(
                                              onTap: () => _launchUrl(context, comp.url),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: const [
                                                  Text('Visit Website', style: TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.bold, fontSize: 11)),
                                                  SizedBox(width: 4),
                                                  Icon(Icons.open_in_new, size: 12, color: JSSColors.primaryMaroon),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        comp.companyName,
                                        style: const TextStyle(color: JSSColors.primaryMaroon, fontWeight: FontWeight.w900, fontSize: 13.5),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        comp.description,
                                        style: const TextStyle(color: JSSColors.textDark, fontSize: 12, height: 1.3, fontWeight: FontWeight.w500),
                                      ),
                                      if (comp.url.isNotEmpty && comp.url != '#') ...[
                                        const SizedBox(height: 6),
                                        Text(
                                          comp.url,
                                          style: TextStyle(color: JSSColors.primaryMaroon.withValues(alpha: 0.7), fontSize: 11, decoration: TextDecoration.underline),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ],
                                  ),
                                )),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
