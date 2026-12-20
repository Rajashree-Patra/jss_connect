import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class BenefitSubsection {
  final String title;
  final List<String> paragraphs;

  const BenefitSubsection({
    required this.title,
    required this.paragraphs,
  });
}

class EmployeeBenefitsScreen extends StatefulWidget {
  const EmployeeBenefitsScreen({super.key});

  @override
  State<EmployeeBenefitsScreen> createState() => _EmployeeBenefitsScreenState();
}

class _EmployeeBenefitsScreenState extends State<EmployeeBenefitsScreen> {
  // Track expanded state for each subsection
  final Set<int> _expandedIndices = {};

  final List<BenefitSubsection> _benefits = const [
    BenefitSubsection(
      title: 'GRATUITY',
      paragraphs: [
        'It is a prescribed benefit plan and is one of the many retirement privileges by the employer to the employee upon leaving the organization. A person who has served in this organization for at least 5 years is eligible for this benefit. This computation is based on his/her average salary, dearness allowance, and the number of years he/she worked in the organization.',
        'The employee is eligible for 15 days of salary for every one calendar year of service in the organization.',
        'All the employees of the institution are provided with the Gratuity (linked to LIC scheme) as per the Govt. of India notification.',
      ],
    ),
    BenefitSubsection(
      title: 'EMPLOYEE PROVIDENT FUND (EPF) & EMPLOYEE PENSION SCHEME:',
      paragraphs: [
        'Employee Provident Fund (EPF) & Employee Pension Schemes are provided to all the eligible employees as per Central Government norms. Under the EPF scheme, 12% of an employee\'s monthly basic salary + dearness allowance subjected to calculations for maximum of 15000/- ceiling limit towards EPF. The employer contribution is 12% (split into 8.33% towards Employees Family Pension Scheme or EFPS) and 3.67% EPF.',
        'Employee Provident Fund (EPF) & Employee Pension Scheme to all the employees of the institution as per the Govt. of India notification.',
      ],
    ),
    BenefitSubsection(
      title: 'GROUP MEDICLAIM FACILITY:',
      paragraphs: [
        'Group mediclaim facility is provided to all the employees of JSSATEB (optional) with cashless hospital admission facility.',
      ],
    ),
    BenefitSubsection(
      title: 'EMPLOYEE STATE INSURANCE CORPORATION:',
      paragraphs: [
        'ESI Medical Benefits. Employees\' State Insurance or ESI is a comprehensive social security program for workers in the event of medical contingencies, such as sickness, maternity, death, or disablement due to employment injury and occupational disease. ESI facility is extended to all the employees with the ceiling limit of total salary Rs. 21,000/- per month.',
      ],
    ),
    BenefitSubsection(
      title: 'MATERNITY BENEFIT',
      paragraphs: [
        'Women Employees can avail 135 days of maternity leave with full salary and shall not exceed two occasions during the service period of the employee. Maternity leave facility under ESI Scheme is also available up to 180 days extended for the ESI scheme employees.',
        'Maternity Leave benefits are extended to all the eligible employees as per Government notification.',
      ],
    ),
    BenefitSubsection(
      title: 'GROUP PERSONAL ACCIDENT POLICY:',
      paragraphs: [
        'All JSSATEB Employees are covered under Group Personal Accident Insurance with Sum Assured of Rs.2,50,000/-, and accidental hospitalization expenses up to Rs 50,000/-. If the staff is met with an accident, not able to attend the duties due to temporary total disabilities, weekly compensation Rs. 5000/- will be payable for a period of 52 weeks.',
      ],
    ),
    BenefitSubsection(
      title: 'EARLY DEATH LIFE INSURANCE (EDLI) SCHEME:',
      paragraphs: [
        'EDLI facility related to the death of the employee during his service period. This is extended to all the employees of JSSATEB up to a limit of 600000/-.',
      ],
    ),
  ];

  void _toggleExpansion(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Employee Benefits',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'EMPLOYEE BENEFITS',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    letterSpacing: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Faculty Welfare, Provident Fund & Statutory Benefits',
                  style: TextStyle(
                    color: JSSColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Subsections Accordion List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _benefits.length,
                itemBuilder: (context, index) {
                  final benefit = _benefits[index];
                  final isExpanded = _expandedIndices.contains(index);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.65),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            onTap: () => _toggleExpansion(index),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                              decoration: const BoxDecoration(
                                color: JSSColors.primaryMaroon,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      benefit.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.4,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    isExpanded ? Icons.remove_rounded : Icons.add_rounded,
                                    color: JSSColors.goldenAccent,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          AnimatedCrossFade(
                            firstChild: const SizedBox.shrink(),
                            secondChild: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              color: Colors.white,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: benefit.paragraphs.map((para) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Text(
                                      para,
                                      style: const TextStyle(
                                        color: JSSColors.textDark,
                                        fontSize: 13.5,
                                        height: 1.5,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            crossFadeState: isExpanded
                                ? CrossFadeState.showSecond
                                : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 220),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
