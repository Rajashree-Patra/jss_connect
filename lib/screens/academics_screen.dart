import 'package:flutter/material.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import '../widgets/official_resource_sections.dart';

class AcademicsScreen extends StatelessWidget {
  const AcademicsScreen({super.key});

  static const List<OfficialResourceGroup> _groups = [
    OfficialResourceGroup(
      title: 'Departments',
      icon: Icons.account_tree_outlined,
      resources: [
        OfficialResource(
          title: 'Civil Engineering',
          url: 'https://jssateb.ac.in/civil_engg',
          detailsAssetPath: 'assets/text/departments/civil_engineering.txt',
        ),
        OfficialResource(
          title: 'Computer Science & Engineering',
          url: 'https://jssateb.ac.in/cs_engg',
          detailsAssetPath:
              'assets/text/departments/computer_science_engineering.txt',
        ),
        OfficialResource(
          title: 'Computer Science & Engineering (AI & ML)',
          url: 'https://jssateb.ac.in/pview/aiml',
          detailsAssetPath: 'assets/text/departments/cse_ai_ml.txt',
        ),
        OfficialResource(
          title: 'Electronics & Communication Engineering',
          url: 'https://jssateb.ac.in/ec_engg',
          detailsAssetPath: 'assets/text/departments/electronics_communication_engineering.txt',
        ),
        OfficialResource(
          title: 'Electronics & Instrumentation Engineering',
          url: 'https://jssateb.ac.in/ei_engg',
          detailsAssetPath: 'assets/text/departments/electronics_instrumentation_engineering.txt',
        ),
        OfficialResource(
          title: 'Information Science & Engineering',
          url: 'https://jssateb.ac.in/is_engg',
          detailsAssetPath:
              'assets/text/departments/information_science_engineering.txt',
        ),
        OfficialResource(
          title: 'Mechanical Engineering',
          url: 'https://jssateb.ac.in/mechanical_engg',
          detailsAssetPath:
              'assets/text/departments/mechanical_engineering.txt',
        ),
        OfficialResource(
          title: 'Robotics & Automation',
          url: 'https://jssateb.ac.in/pview/ra',
          detailsAssetPath: 'assets/text/departments/robotics_automation.txt',
        ),
        OfficialResource(
          title: 'Bachelor of Computer Applications',
          url: 'https://jssateb.ac.in/pview/bca',
          detailsAssetPath: 'assets/text/departments/bca.txt',
        ),
        OfficialResource(
          title: 'M.Tech Data Science',
          url: 'https://jssateb.ac.in/assets/M.Tech-DS.pdf',
          detailsAssetPath: 'assets/text/departments/mtech_data_science.txt',
        ),
        OfficialResource(
          title: 'Master of Computer Applications',
          url: 'https://jssateb.ac.in/pview/mca',
          detailsAssetPath: 'assets/text/departments/mca.txt',
        ),
        OfficialResource(
          title: 'Master of Business Administration',
          url: 'https://jssateb.ac.in/pview/mba',
          detailsAssetPath: 'assets/text/departments/mba.txt',
        ),
        OfficialResource(
          title: 'Physics Department',
          url: 'https://jssateb.ac.in/pview/physics_dept',
          detailsAssetPath: 'assets/text/departments/physics.txt',
        ),
        OfficialResource(
          title: 'Chemistry Department',
          url: 'https://jssateb.ac.in/pview/chemistry_dept',
          detailsAssetPath: 'assets/text/departments/chemistry.txt',
        ),
        OfficialResource(
          title: 'Mathematics Department',
          url: 'https://jssateb.ac.in/pview/maths',
          detailsAssetPath: 'assets/text/departments/mathematics.txt',
        ),
        OfficialResource(
          title: 'B.Sc. Honours',
          url: 'https://jssateb.ac.in/pview/BscHonours',
          detailsAssetPath: 'assets/text/departments/bsc_honours.txt',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Calendar of Events',
      icon: Icons.calendar_month_outlined,
      resources: [
        OfficialResource(
          title: 'VI Semester 2025-26',
          url: 'https://jssateb.ac.in/assets/JSSATEB_COE_VI_EVEN_2025-26.pdf',
        ),
        OfficialResource(
          title: 'II & IV Semester 2025-26',
          url: 'https://jssateb.ac.in/assets/REVISED_ JSSATEB_COE_II_IV_EVEN_2025-26 (1).pdf',
        ),
        OfficialResource(
          title: 'PG IV Semester 2025-26 — M.Tech Data Science',
          url: 'https://jssateb.ac.in/assets/JSSATEB_Calendar_of_Events_PG_IV SEM _2025-26 - M. Tech DS Only.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Professional Bodies',
      icon: Icons.groups_2_outlined,
      resources: [
        OfficialResource(
          title: 'IEEE',
          url: 'https://jssateb.ac.in/pview/ieee',
        ),
        OfficialResource(title: 'CSI', url: 'https://jssateb.ac.in/pview/csi'),
        OfficialResource(title: 'SAE', url: 'https://jssateb.ac.in/pview/sae'),
        OfficialResource(title: 'IIF', url: 'https://jssateb.ac.in/pview/iif'),
        OfficialResource(
          title: 'IETE',
          url: 'https://jssateb.ac.in/pview/iete',
        ),
        OfficialResource(
          title: 'ISTE',
          url: 'https://jssateb.ac.in/pview/iste',
        ),
        OfficialResource(
          title: 'FPSI',
          url: 'https://jssateb.ac.in/pview/fpsi',
        ),
        OfficialResource(
          title: 'ISOI',
          url: 'https://jssateb.ac.in/pview/ISOI',
        ),
        OfficialResource(
          title: 'IIIE',
          url: 'https://jssateb.ac.in/pview/IIIE',
        ),
        OfficialResource(
          title: 'ACCE',
          url: 'https://jssateb.ac.in/pview/ACCE',
        ),
        OfficialResource(title: 'ICI', url: 'https://jssateb.ac.in/pview/ICI'),
        OfficialResource(
          title: 'QCFI',
          url: 'https://jssateb.ac.in/pview/qcfi1',
        ),
        OfficialResource(title: 'BAI', url: 'https://jssateb.ac.in/pview/BAI'),
      ],
    ),
    OfficialResourceGroup(
      title: 'JSS Collaborations & MoUs',
      icon: Icons.handshake_outlined,
      resources: [
        OfficialResource(
          title: 'Industry collaborations and Memoranda of Understanding',
          url: 'https://jssateb.ac.in/pview/collaberation',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return JSSGeometricBackground(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Academics',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Explore departments, academic calendars, professional bodies, and JSS collaborations.',
            style: TextStyle(
              color: JSSColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          const OfficialResourceSections(groups: _groups),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
