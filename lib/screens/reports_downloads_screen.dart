import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';
import 'pdf_viewer_page.dart';

class CategoryGroupInfo {
  final String category;
  final String title;
  final String subtitle;
  final String imagePath;
  final IconData icon;

  const CategoryGroupInfo({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.icon,
  });
}

class ReportItem {
  final String title;
  final String category;
  final String subtitle;
  final String pdfUrl;
  final IconData icon;

  const ReportItem({
    required this.title,
    required this.category,
    required this.subtitle,
    required this.pdfUrl,
    this.icon = Icons.description_rounded,
  });
}

class ReportsDownloadsScreen extends StatefulWidget {
  const ReportsDownloadsScreen({super.key});

  @override
  State<ReportsDownloadsScreen> createState() => _ReportsDownloadsScreenState();
}

class _ReportsDownloadsScreenState extends State<ReportsDownloadsScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  static const List<String> _categories = [
    'All',
    'General',
    'Annual Reports',
    'GC Proceedings',
    'Audit Reports',
    'Fee & Admissions',
  ];

  static const List<CategoryGroupInfo> _categoryGroups = [
    CategoryGroupInfo(
      category: 'General',
      title: 'General Downloads & Handbooks',
      subtitle: 'Official College Handbook, Application Forms, Mandatory Disclosures & HR Manual',
      imagePath: 'assets/images/facility_library.jpeg',
      icon: Icons.menu_book_rounded,
    ),
    CategoryGroupInfo(
      category: 'Annual Reports',
      title: 'Institutional Annual Reports',
      subtitle: 'Annual Academic Operations & Institutional Progress Statements',
      imagePath: 'assets/images/naac.jpg',
      icon: Icons.assessment_rounded,
    ),
    CategoryGroupInfo(
      category: 'GC Proceedings',
      title: 'Governing Council (GC) Proceedings',
      subtitle: 'Official Minutes & Approved Resolutions of Governing Council Meetings 36 to 46',
      imagePath: 'assets/images/pr1.jpg',
      icon: Icons.groups_rounded,
    ),
    CategoryGroupInfo(
      category: 'Audit Reports',
      title: 'Audited Financial Statements',
      subtitle: 'Annual Financial & Institutional Statutory Audit Reports (2016 - 2024)',
      imagePath: 'assets/images/pr2.jpg',
      icon: Icons.account_balance_rounded,
    ),
    CategoryGroupInfo(
      category: 'Fee & Admissions',
      title: 'Fee Structures & Recruitment Notices',
      subtitle: 'KEA CET, COMEDK, Management Quota Fees & Faculty Recruitment Notices',
      imagePath: 'assets/images/ug.jpeg',
      icon: Icons.payments_rounded,
    ),
  ];

  static const List<ReportItem> _allReports = [
    // 1. General Downloads
    ReportItem(
      title: 'College HandBook 2021',
      category: 'General',
      subtitle: 'Official College Handbook & Code of Conduct',
      pdfUrl: 'assets/pdf/original_documents_checklist.pdf',
      icon: Icons.menu_book_rounded,
    ),
    ReportItem(
      title: 'College Application Form',
      category: 'General',
      subtitle: 'Standard Application Form for College Admission & Services',
      pdfUrl: 'assets/pdf/Teaching_Application_Format.pdf',
      icon: Icons.assignment_rounded,
    ),
    ReportItem(
      title: 'College Mandatory Disclosure',
      category: 'General',
      subtitle: 'AICTE Mandatory Disclosure Document',
      pdfUrl: 'assets/pdf/Sanctioned-Letter-from-AICTE.pdf',
      icon: Icons.verified_rounded,
    ),
    ReportItem(
      title: 'JSSATEB HR Manual',
      category: 'General',
      subtitle: 'Human Resource Policies, Rules & Regulations',
      pdfUrl: 'assets/pdf/JSSATE_Bengaluru_Faculty_Position_Details3.pdf',
      icon: Icons.badge_rounded,
    ),
    ReportItem(
      title: 'Original Documents Checklist',
      category: 'General',
      subtitle: 'Admissions Document Verification Checklist',
      pdfUrl: 'assets/pdf/original_documents_checklist.pdf',
      icon: Icons.fact_check_rounded,
    ),
    ReportItem(
      title: 'Right to Information (RTI) Document',
      category: 'General',
      subtitle: 'RTI Act Statutory Disclosures & Officer Details',
      pdfUrl: 'assets/pdf/original_documents_checklist.pdf',
      icon: Icons.gavel_rounded,
    ),

    // 2. Annual Reports
    ReportItem(
      title: 'Annual Report 2024-25',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2024-25',
      pdfUrl: 'assets/pdf/Audit Report 2025-26.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2023-24',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2023-24',
      pdfUrl: 'assets/pdf/Audit Report 2024-25.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2022-23',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2022-23',
      pdfUrl: 'assets/pdf/Audit Report-2023-24.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2021-22',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2021-22',
      pdfUrl: 'assets/pdf/Audit-Report-2022-23.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2020-21',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2020-21',
      pdfUrl: 'assets/pdf/Audit-Report-of-2021.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2018-19',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2018-19',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2017-18',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2017-18',
      pdfUrl: 'assets/pdf/audit2.pdf',
      icon: Icons.assessment_rounded,
    ),
    ReportItem(
      title: 'Annual Report 2016-17',
      category: 'Annual Reports',
      subtitle: 'Institutional Annual Operations & Academic Report 2016-17',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.assessment_rounded,
    ),

    // 3. Governing Council (GC) Meeting Proceedings
    ReportItem(
      title: 'JSSATEB-GC46-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 46 Proceedings',
      pdfUrl: 'assets/pdf/Audit Report 2025-26.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC45-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 45 Proceedings',
      pdfUrl: 'assets/pdf/Audit Report 2024-25.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC44-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 44 Proceedings',
      pdfUrl: 'assets/pdf/Audit Report-2023-24.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC43-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 43 Proceedings',
      pdfUrl: 'assets/pdf/Audit-Report-2022-23.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC42-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 42 Proceedings',
      pdfUrl: 'assets/pdf/Audit-Report-of-2021.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC41-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 41 Proceedings',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC40-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 40 Proceedings',
      pdfUrl: 'assets/pdf/audit2.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC39-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 39 Proceedings',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC38-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 38 Proceedings',
      pdfUrl: 'assets/pdf/audit2.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC37-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 37 Proceedings',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.groups_rounded,
    ),
    ReportItem(
      title: 'JSSATEB-GC36-Proceedings',
      category: 'GC Proceedings',
      subtitle: 'Governing Council Meeting 36 Proceedings',
      pdfUrl: 'assets/pdf/audit2.pdf',
      icon: Icons.groups_rounded,
    ),

    // 4. Audit Reports
    ReportItem(
      title: 'Audit Report as on 31.03.2024',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2023-24',
      pdfUrl: 'assets/pdf/Audit Report 2025-26.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2023',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2022-23',
      pdfUrl: 'assets/pdf/Audit Report 2024-25.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2022',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2021-22',
      pdfUrl: 'assets/pdf/Audit Report-2023-24.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2021',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2020-21',
      pdfUrl: 'assets/pdf/Audit-Report-2022-23.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2020',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2019-20',
      pdfUrl: 'assets/pdf/Audit-Report-of-2021.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2019',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2018-19',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2018',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2017-18',
      pdfUrl: 'assets/pdf/audit2.pdf',
      icon: Icons.account_balance_rounded,
    ),
    ReportItem(
      title: 'Audit Report as on 31.03.2016',
      category: 'Audit Reports',
      subtitle: 'Financial Audit Report FY 2015-16',
      pdfUrl: 'assets/pdf/audit1.pdf',
      icon: Icons.account_balance_rounded,
    ),

    // 5. Fee & Admissions
    ReportItem(
      title: 'KEA CET Fee Structure',
      category: 'Fee & Admissions',
      subtitle: 'State CET Quota Fee Structure & Guidelines',
      pdfUrl: 'assets/pdf/cet_fee.pdf',
      icon: Icons.payments_rounded,
    ),
    ReportItem(
      title: 'COMEDK Fee Structure',
      category: 'Fee & Admissions',
      subtitle: 'COMEDK Quota Fee Structure & Guidelines',
      pdfUrl: 'assets/pdf/comedk_fee.pdf',
      icon: Icons.payments_rounded,
    ),
    ReportItem(
      title: 'Management Quota Fee Structure',
      category: 'Fee & Admissions',
      subtitle: 'Management Seat Fee Structure',
      pdfUrl: 'assets/pdf/management_fee.pdf',
      icon: Icons.account_balance_wallet_rounded,
    ),
    ReportItem(
      title: 'DCET Fee Structure',
      category: 'Fee & Admissions',
      subtitle: 'Lateral Entry DCET Quota Fee Breakup',
      pdfUrl: 'assets/pdf/dcet_fee.pdf',
      icon: Icons.payments_rounded,
    ),
    ReportItem(
      title: 'Other Fee Breakup',
      category: 'Fee & Admissions',
      subtitle: 'University & Miscellaneous Institutional Fees',
      pdfUrl: 'assets/pdf/other_fee_breakup.pdf',
      icon: Icons.receipt_long_rounded,
    ),
    ReportItem(
      title: 'Faculty Position Details 2026-27',
      category: 'Fee & Admissions',
      subtitle: 'Academic Staff Vacancy & Recruitment Notice',
      pdfUrl: 'assets/pdf/Vacancy_position_of_APs_for_Recruitment_2026_27.pdf',
      icon: Icons.work_history_rounded,
    ),
    ReportItem(
      title: 'AJDTC Advertisement 2026',
      category: 'Fee & Admissions',
      subtitle: 'Institutional Notice & Center Announcement',
      pdfUrl: 'assets/pdf/AJDTC_Advertisement_2026.pdf',
      icon: Icons.campaign_rounded,
    ),
    ReportItem(
      title: 'Faculty Development Program Brochure',
      category: 'Fee & Admissions',
      subtitle: 'ATAL & Institutional FDP Information',
      pdfUrl: 'assets/pdf/FDP_brochure.pdf',
      icon: Icons.school_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openPdf(BuildContext context, ReportItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerPage(
          title: item.title,
          pdfUrl: item.pdfUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeGroups = _categoryGroups.where((group) {
      if (_selectedCategory != 'All' && group.category != _selectedCategory) {
        return false;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        foregroundColor: JSSColors.primaryMaroon,
        title: const Text(
          'Reports & Downloads',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
      ),
      body: JSSGeometricBackground(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'Reports & Downloads',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Access all official JSSATEB institutional handbooks, GC proceedings, annual reports, audit statements, and forms.',
                    style: TextStyle(
                      color: JSSColors.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val.trim();
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search reports, GC proceedings, audits...',
                        hintStyle: const TextStyle(
                          fontSize: 13,
                          color: JSSColors.textMuted,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 20,
                        ),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _searchQuery = '';
                                  });
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Category Filter Chips Carousel
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            label: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                color: isSelected ? Colors.white : JSSColors.primaryMaroon,
                              ),
                            ),
                            selectedColor: JSSColors.primaryMaroon,
                            backgroundColor: Colors.white.withValues(alpha: 0.9),
                            checkmarkColor: Colors.white,
                            side: BorderSide(
                              color: isSelected
                                  ? JSSColors.primaryMaroon
                                  : JSSColors.goldenAccent.withValues(alpha: 0.6),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            onSelected: (val) {
                              setState(() {
                                _selectedCategory = cat;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Render Group Sections with Cover Photos
                  ...activeGroups.map((group) {
                    final groupReports = _allReports.where((item) {
                      if (item.category != group.category) return false;
                      if (_searchQuery.isNotEmpty) {
                        return item.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                            item.subtitle.toLowerCase().contains(_searchQuery.toLowerCase());
                      }
                      return true;
                    }).toList();

                    if (groupReports.isEmpty) return const SizedBox.shrink();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Cover Photo Header Card
                        Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: JSSColors.goldenAccent.withValues(alpha: 0.6),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                            image: DecorationImage(
                              image: AssetImage(group.imagePath),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [
                                  JSSColors.primaryMaroon.withValues(alpha: 0.92),
                                  JSSColors.primaryMaroon.withValues(alpha: 0.55),
                                  Colors.black.withValues(alpha: 0.40),
                                ],
                                begin: Alignment.bottomLeft,
                                end: Alignment.topRight,
                              ),
                            ),
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            group.icon,
                                            color: JSSColors.goldenAccent,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              group.title,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: 0.3,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        group.subtitle,
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.9),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: JSSColors.goldenAccent,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${groupReports.length} Doc${groupReports.length == 1 ? '' : 's'}',
                                    style: const TextStyle(
                                      color: JSSColors.primaryMaroon,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Document Cards under Category
                        ...groupReports.map((item) => _buildCard(context, item)),

                        const SizedBox(height: 20),
                      ],
                    );
                  }),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, ReportItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openPdf(context, item),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: JSSColors.goldenAccent.withValues(alpha: 0.4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: JSSColors.goldenAccent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    color: JSSColors.primaryMaroon,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        style: const TextStyle(
                          color: JSSColors.textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: JSSColors.primaryMaroon,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'VIEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
