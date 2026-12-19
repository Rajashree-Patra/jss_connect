import 'package:flutter/material.dart';

import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import '../widgets/official_resource_sections.dart';

class AboutContactScreen extends StatelessWidget {
  const AboutContactScreen({super.key});

  static const List<OfficialResourceGroup> _groups = [
    OfficialResourceGroup(
      title: 'About JSSMVP, JSSATEB & Policy',
      icon: Icons.account_balance_outlined,
      resources: [
        OfficialResource(
          title: 'About JSSMVP',
          url: 'https://jssateb.ac.in/pview/about_mvp',
        ),
        OfficialResource(
          title: 'About JSSATEB',
          url: 'https://jssateb.ac.in/about',
        ),
        OfficialResource(
          title: 'Vision, Mission & Quality Policy',
          url: 'https://jssateb.ac.in/pview/vision_mission',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Messages',
      icon: Icons.record_voice_over_outlined,
      resources: [
        OfficialResource(
          title: 'Message from Joint Director',
          url: 'https://jssateb.ac.in/pview/Jointdirectormsg',
        ),
        OfficialResource(
          title: 'Message from Principal',
          url: 'https://jssateb.ac.in/pview/principal_msg',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Governance',
      icon: Icons.account_tree_outlined,
      resources: [
        OfficialResource(
          title: 'Institutional Organogram',
          url: 'https://jssateb.ac.in/assets/Organizational-chart.pdf',
        ),
        OfficialResource(
          title: 'JSS Service Rules',
          url: 'https://jssateb.ac.in/assets/JSS-Service-Rules.pdf',
        ),
        OfficialResource(
          title: 'Statutory Committees 2026-27',
          url: 'https://jssateb.ac.in/assets/JSSATEB_ Website_Committees_Statuatory 26-27_28.09.2026.pdf',
        ),
        OfficialResource(
          title: 'Administrative Committees 2026-27',
          url: 'https://jssateb.ac.in/assets/JSSATEB_ Website_Committees_Admin_ 26-27_ 28-09-2026.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Administration',
      icon: Icons.manage_accounts_outlined,
      resources: [
        OfficialResource(
          title: 'Principal',
          url: 'https://jssateb.ac.in/pview/principal_msg',
        ),
        OfficialResource(
          title: 'Dean Academics',
          url: 'https://jssateb.ac.in/pview/dean_academics',
        ),
        OfficialResource(
          title: 'Dean Research',
          url: 'https://jssateb.ac.in/pview/dean_research',
        ),
        OfficialResource(
          title: 'Dean Student Welfare',
          url: 'https://jssateb.ac.in/pview/dean_student_welfare',
        ),
        OfficialResource(
          title: 'Administrative Section',
          url: 'https://jssateb.ac.in/pview/admin_officer',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'CICC Details',
      icon: Icons.shield_outlined,
      resources: [
        OfficialResource(
          title: 'CICC Committee Members 2025-26',
          url: 'https://jssateb.ac.in/assets/JSS_Circular_CICC 2025-26 23-Oct-2025 (1).pdf',
        ),
        OfficialResource(
          title: 'CICC Annual Report 2024-25',
          url: 'https://jssateb.ac.in/assets/CICC-2024-25-Annual-Report.pdf',
        ),
        OfficialResource(
          title: 'CICC Annual Report 2023-24',
          url: 'https://jssateb.ac.in/assets/Annual Report CICC 2023-24-Signed.pdf',
        ),
        OfficialResource(
          title: 'CICC Annual Report 2022-23',
          url: 'https://jssateb.ac.in/assets/Annua_Report_2022_23.pdf',
        ),
        OfficialResource(
          title: 'UGC Regulations',
          url: 'https://jssateb.ac.in/assets/UGC_Regulations.pdf',
        ),
        OfficialResource(
          title: 'Sexual Harassment Act 2013',
          url: 'https://jssateb.ac.in/assets/Sexual_harassment_Act_2013.pdf',
        ),
        OfficialResource(
          title: 'UGC Saksham Portal Information',
          url: 'https://jssateb.ac.in/assets/UGC_Saksham_Portal_Mail.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'AICTE EOA',
      icon: Icons.verified_outlined,
      resources: [
        OfficialResource(
          title: 'AICTE EOA 2025-26',
          url: 'https://jssateb.ac.in/assets/AICTE EOA for AY 2025-26 signed.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2025',
          url: 'https://jssateb.ac.in/assets/AICTE-EOA-2025.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2024-25',
          url: 'https://jssateb.ac.in/assets/AICTE-EOA-2024-25.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2023',
          url: 'https://jssateb.ac.in/assets/AICTE EOA 2023.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2022',
          url: 'https://jssateb.ac.in/assets/AICTE EOA 2022.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2021',
          url: 'https://jssateb.ac.in/assets/AICTE EOA 2021.pdf',
        ),
        OfficialResource(
          title: 'AICTE EOA 2020',
          url: 'https://jssateb.ac.in/assets/AICTE EOA 2020.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Audit Reports',
      icon: Icons.receipt_long_outlined,
      resources: [
        OfficialResource(
          title: 'Audit Report 2025-26',
          url: 'https://jssateb.ac.in/assets/Audit Report 2025-26.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2024-25',
          url: 'https://jssateb.ac.in/assets/Audit Report 2024-25.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2023-24',
          url: 'https://jssateb.ac.in/assets/Audit Report-2023-24.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2022-23',
          url: 'https://jssateb.ac.in/assets/Audit-Report-2022-23.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2021-22',
          url: 'https://jssateb.ac.in/assets/images/pdf/Audit-Report-of-2021.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2020-21',
          url: 'https://jssateb.ac.in/assets/images/pdf/audit1.pdf',
        ),
        OfficialResource(
          title: 'Audit Report 2019-20',
          url: 'https://jssateb.ac.in/assets/images/pdf/audit2.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'VTU University Affiliation',
      icon: Icons.school_outlined,
      resources: [
        OfficialResource(
          title: 'VTU Affiliation 2025-26',
          url: 'https://jssateb.ac.in/assets/VTU-EOA-2025-26-with-digital-sign.pdf',
        ),
        OfficialResource(
          title: 'VTU Affiliation 2024-25',
          url: 'https://jssateb.ac.in/assets/VTU-Affiliation-2024-25.pdf',
        ),
        OfficialResource(
          title: 'VTU Affiliation 2023-24',
          url: 'https://jssateb.ac.in/assets/VTU-Affiliation-letter-Ay-2023-24.pdf',
        ),
        OfficialResource(
          title: 'VTU Affiliation 2022-23',
          url: 'https://jssateb.ac.in/assets/VTU-EOA-22-23.pdf',
        ),
        OfficialResource(
          title: 'VTU Affiliation 2021-22',
          url: 'https://jssateb.ac.in/assets/VTU EOA 2021-22.pdf',
        ),
        OfficialResource(
          title: 'VTU Affiliation 2020-21',
          url: 'https://jssateb.ac.in/assets/VTU EOA 20-21.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Accreditation and Ranking',
      icon: Icons.emoji_events_outlined,
      resources: [
        OfficialResource(
          title: 'Accreditation and Ranking',
          url: 'https://jssateb.ac.in/pview/accreditation',
        ),
        OfficialResource(
          title: 'Green Ranking Certificate',
          url: 'https://jssateb.ac.in/assets/Green Ranking Certificate.pdf',
        ),
        OfficialResource(
          title: 'Chronicle Engineering Survey 2023',
          url: 'https://jssateb.ac.in/assets/11th Chronicle Engineering Survey 2023 (1) (1).pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Moodle',
      icon: Icons.menu_book_outlined,
      resources: [
        OfficialResource(
          title: 'Open Moodle',
          url: 'http://103.174.70.234/moodle/',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'JSSATEB Green Initiatives',
      icon: Icons.eco_outlined,
      resources: [
        OfficialResource(
          title: 'Green Initiatives',
          url: 'https://jssateb.ac.in/pview/green_initiatives',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'College Automation Systems',
      icon: Icons.settings_applications_outlined,
      resources: [
        OfficialResource(
          title: 'College Automation System',
          url: 'https://jssateb.ac.in/pview/CAS',
        ),
        OfficialResource(
          title: 'ERP Login',
          url: 'https://jssateb.azurewebsites.net/rapps/Home/login.aspx?E=1',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Employee Benefits',
      icon: Icons.card_giftcard_outlined,
      resources: [
        OfficialResource(
          title: 'Employee Benefits',
          url: 'https://jssateb.ac.in/pview/e_benefits',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'Reports and Downloads',
      icon: Icons.download_outlined,
      resources: [
        OfficialResource(
          title: 'Reports and Downloads',
          url: 'https://jssateb.ac.in/pview/reports_downloads',
        ),
        OfficialResource(
          title: 'Mandatory Disclosure 2026',
          url: 'https://jssateb.ac.in/assets/Mandatory Disclosure 2026.pdf',
        ),
        OfficialResource(
          title: 'Annual Report 2024-25',
          url: 'https://jssateb.ac.in/assets/Annual-Report-2024-25.pdf',
        ),
        OfficialResource(
          title: 'College Prospectus',
          url: 'https://jssateb.ac.in/assets/images/pdf/Prospectus.pdf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'NIRF',
      icon: Icons.bar_chart_outlined,
      resources: [
        OfficialResource(
          title: 'NIRF Details',
          url: 'https://jssateb.ac.in/pview/nirf',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'NAAC',
      icon: Icons.verified_user_outlined,
      resources: [
        OfficialResource(
          title: 'NAAC and IQAC',
          url: 'https://jssateb.ac.in/pview/naac',
        ),
      ],
    ),
    OfficialResourceGroup(
      title: 'IRINS',
      icon: Icons.science_outlined,
      resources: [
        OfficialResource(
          title: 'JSSATEB IRINS Portal',
          url: 'https://jssateb.irins.org/',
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
            'About Us',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: JSSColors.primaryMaroon,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'JSSATE Bengaluru was established in 1997 under JSS Mahavidyapeetha. The campus is affiliated with VTU and offers engineering, management, and research programs.',
            style: TextStyle(
              color: JSSColors.textMuted,
              fontSize: 13,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.55),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vision',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'To be among the finest institutions providing Engineering and Management Education empowered with research, innovation and entrepreneurship.',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Mission',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Strive for excellence in teaching and learning; encourage research, innovation and entrepreneurship; and uphold the highest ethical standards.',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Quality Policy',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Achieve excellence in technical education, research and consultancy through outcome-based education, continuous improvement and innovation.',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const OfficialResourceSections(groups: _groups),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.55),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contact Information',
                  style: TextStyle(
                    color: JSSColors.primaryMaroon,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'JSS Academy of Technical Education\nDr. Vishnuvardhan Road, Uttarahalli-Kengeri Road,\nBengaluru - 560 060, Karnataka, India\n\n+91 80 2848 0129 / 2848 2125\ninfo@jssateb.ac.in',
                  style: TextStyle(
                    color: JSSColors.textDark,
                    fontSize: 12.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
