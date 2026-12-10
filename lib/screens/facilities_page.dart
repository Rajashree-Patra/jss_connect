import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class StaffMember {
  final String name;
  final String designation;
  final String department;
  final String phone;
  final String email;

  const StaffMember({
    required this.name,
    required this.designation,
    required this.department,
    required this.phone,
    required this.email,
  });
}

class ResourceLink {
  final String title;
  final String url;
  final String type; // 'portal', 'pdf', 'tool', 'policy'

  const ResourceLink({
    required this.title,
    required this.url,
    required this.type,
  });
}

class DetailSection {
  final String sectionTitle;
  final IconData icon;
  final List<Map<String, String>> keyValues;
  final List<String> bulletPoints;

  const DetailSection({
    required this.sectionTitle,
    required this.icon,
    this.keyValues = const [],
    this.bulletPoints = const [],
  });
}

class DetailedFacilityItem {
  final String id;
  final String title;
  final String category;
  final String subtitle;
  final IconData icon;
  final String overview;
  final String location;
  final Map<String, String> quickStats;
  final List<DetailSection> sections;
  final List<StaffMember> staffDirectory;
  final List<ResourceLink> digitalLinks;
  final List<String> rulesAndTimings;

  const DetailedFacilityItem({
    required this.id,
    required this.title,
    required this.category,
    required this.subtitle,
    required this.icon,
    required this.overview,
    required this.location,
    required this.quickStats,
    required this.sections,
    required this.staffDirectory,
    required this.digitalLinks,
    required this.rulesAndTimings,
  });
}

class FacilitiesPage extends StatefulWidget {
  final String? initialCategory;

  const FacilitiesPage({super.key, this.initialCategory});

  @override
  State<FacilitiesPage> createState() => _FacilitiesPageState();
}

class _FacilitiesPageState extends State<FacilitiesPage> {
  late String _selectedCategory;
  final Set<String> _expandedFacilityIds = {};

  Future<void> _launchURL(BuildContext context, String urlString) async {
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
            content: Text('Opening Link: $urlString'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  final List<DetailedFacilityItem> _facilities = const [
    // 1. LIBRARY & INFORMATION CENTRE
    DetailedFacilityItem(
      id: 'library',
      title: 'Library & Information Centre',
      category: 'Library',
      subtitle: '2018 sq.m Area • 48,727 Volumes • RFID & LIBSOFT 12.0',
      icon: Icons.local_library_outlined,
      location: 'Ground & 1st Floor, "B" Block',
      overview:
          'The Library & Information Centre at JSSATE-Bangalore occupies a spacious carpet area of 2018.18 sq. meters across the Ground and First floors of Block B. It is fully automated using LIBSOFT (v12.0) with integrated RFID technology, offering comprehensive print and digital learning resources.',
      quickStats: {
        'Total Volumes': '48,727',
        'Distinct Titles': '15,619',
        'E-Journals': '7,918',
        'E-Books': '51,662',
        'Seating Capacity': '350+ Seats',
        'Software': 'LIBSOFT 12.0 & RFID',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Working Hours & Timings',
          icon: Icons.access_time_filled,
          keyValues: [
            {'Reference Section': '9:00 AM – 9:00 PM'},
            {'Circulation Section': '9:00 AM – 4:00 PM'},
            {'Lending & Newspaper Section': '9:00 AM – 4:00 PM'},
            {'Issue Counter Closing': 'Closes 30 mins before library closing'},
          ],
        ),
        DetailSection(
          sectionTitle: 'Floor Layout & Facilities',
          icon: Icons.layers_outlined,
          bulletPoints: [
            'Ground Floor: Circulation & Book Bank Section, Reprographic (Photocopy) Section, Technical Section, MBA Section, Newspaper Section, and 2 Discussion Rooms.',
            'First Floor: Reference Section (350 seating capacity), Digital Library, Audio-Visual Section, and 2 Discussion Rooms.',
            'General Book Bank: Students can borrow up to 5 books for the entire semester.',
            'SC/ST & Backward Book Bank: Provision to borrow 5 additional books for the full semester.',
            'Discussion Rooms: 4 private rooms equipped with whiteboards for collaborative academic projects.',
            'Audio/Visual Room: Air-conditioned space configured for academic video lectures and webinars.',
          ],
        ),
        DetailSection(
          sectionTitle: 'Collection Statistics',
          icon: Icons.bar_chart_rounded,
          keyValues: [
            {'Total Volumes': '48,727'},
            {'Unique Titles': '15,619'},
            {'Hardcopy Technical Journals': '10'},
            {'General Magazines': '11'},
            {'Newspapers': '12 Subscriptions'},
            {'E-Journals': '7,918'},
            {'E-Books': '51,662'},
            {'CD-ROMs': '1,339'},
            {'Bound Back-Volumes': '1,500 Volumes'},
          ],
        ),
      ],
      staffDirectory: [
        StaffMember(
          name: 'Mrs. Keertikumari M Awati',
          designation: 'Librarian (I/C)',
          department: 'B.Sc., MLISc., M.Phil., PGDLAN',
          phone: '+91-9481783032',
          email: 'keerthikumariawati@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Muralidhara',
          designation: 'Assistant Librarian',
          department: 'B.A., MLISc., M.Phil',
          phone: '+91-8971112829',
          email: 'muralidhara@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Kumar D M',
          designation: 'Programmer',
          department: 'B.Sc., MLISc., PGDBC',
          phone: '+91-9480030048',
          email: 'dmkumar@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Basavanna B',
          designation: 'SDA',
          department: 'M.A., BLISc.',
          phone: '+91-9739106174',
          email: 'basavannab@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Chinnaswamy',
          designation: 'Library Assistant',
          department: 'CLISc',
          phone: '+91-8088883055',
          email: 'chinnaswamyg@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Siddaraju S H',
          designation: 'Library Assistant',
          department: 'CLISc',
          phone: '+91-9141076142',
          email: 'siddarajush@jssateb.ac.in',
        ),
      ],
      digitalLinks: [
        ResourceLink(
          title: 'FREE E-JOURNALS List & Access (PDF)',
          url: 'https://jssateb.ac.in/assets/Free-E-Journals.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'FREE E-BOOKS Annexure with QR Code (PDF)',
          url: 'https://jssateb.ac.in/assets/Annexture 2025-26 with qr.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'OPAC Library Search Guide (PDF)',
          url: 'https://jssateb.ac.in/assets/OPAC-(ONLINE-PUBLIC-ACCESS-CATALOGUE )-LIBRARY-COLLECTIONS-SEARCH.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Other Useful Digital Links (PDF)',
          url: 'https://jssateb.ac.in/assets/Other-Useful-Links.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Thesis and Dissertations Resources (PDF)',
          url: 'https://jssateb.ac.in/assets/Thesis-and-Dessertations.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Rare Books Archive Links (PDF)',
          url: 'https://jssateb.ac.in/assets/Rare-Books-Link.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'VTU Consortium Digital Portal',
          url: 'https://access.vtuconsortium.com/jssate',
          type: 'portal',
        ),
        ResourceLink(
          title: 'Web OPAC (Outside Campus Access)',
          url: 'http://112.133.239.70/opac',
          type: 'portal',
        ),
        ResourceLink(
          title: 'LAN OPAC (Campus Access)',
          url: 'http://172.16.22.165/opac',
          type: 'portal',
        ),
        ResourceLink(
          title: 'Drillbit Anti-Plagiarism Tool',
          url: 'https://www.drillbitplagirismcheck.com',
          type: 'tool',
        ),
        ResourceLink(
          title: 'Turnitin Anti-Plagiarism Platform',
          url: 'https://in.turnitin.com',
          type: 'tool',
        ),
        ResourceLink(
          title: 'National Digital Library of India (NDLI)',
          url: 'https://ndl.iitkgp.ac.in',
          type: 'portal',
        ),
        ResourceLink(
          title: 'Directory of Open Access Journals (DOAJ)',
          url: 'https://www.doaj.org',
          type: 'portal',
        ),
        ResourceLink(
          title: 'SWAYAM E-Learning Portal',
          url: 'https://swayam.gov.in',
          type: 'portal',
        ),
      ],
      rulesAndTimings: [
        'Borrower is responsible for any loss or non-return of books issued on their card.',
        'Personal books, bags, and coats are strictly prohibited inside the library.',
        'Smart Card is mandatory for all book transactions.',
        'Loss of book requires replacement with a brand-new copy or paying double the original cost.',
        'Strict silence must be maintained. Writing or underlining in library books is prohibited.',
        'Fine of ₹100 is charged for issuing a duplicate lost ID card.',
      ],
    ),

    // 2. HOSTEL ACCOMMODATION
    DetailedFacilityItem(
      id: 'hostel',
      title: 'Hostel Accommodation (Boys & Girls)',
      category: 'Hostel',
      subtitle: '453 Boys Capacity • 315 Girls Capacity • 24/7 CCTV & Security',
      icon: Icons.hotel_outlined,
      location: 'On-Campus Residential Blocks',
      overview:
          'JSSATEB provides comprehensive on-campus residential accommodation comprising 2 Boys Hostels (capacity: 453) and 1 Girls Hostel (capacity: 315). Managed by resident Wardens and a Hostel Committee, the hostels offer a safe, disciplined, and home-like environment.',
      quickStats: {
        'Boys Capacity': '453 Boarders',
        'Girls Capacity': '315 Boarders',
        'Boys Rooms': '15 Single / 146 Triple',
        'Girls Rooms': '6 Single / 109 Triple',
        'Power Backup': '24/7 DG Sets',
        'Water Supply': 'Solar Hot Water & RO',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Capacity & Room Breakdown',
          icon: Icons.bed_outlined,
          keyValues: [
            {'Boys Hostel Capacity': '453 Boarders'},
            {'Boys Single Rooms': '15 Rooms (Attached Bath & Toilet)'},
            {'Boys Triple Sharing': '146 Rooms (General Bath & Toilet)'},
            {'Girls Hostel Capacity': '315 Boarders'},
            {'Girls Single Rooms': '6 Rooms (Attached Bath)'},
            {'Girls Triple Sharing': '109 Rooms (Attached Bath)'},
          ],
        ),
        DetailSection(
          sectionTitle: 'Mess Timings & Dining Schedule',
          icon: Icons.restaurant_menu_outlined,
          keyValues: [
            {'Boys Breakfast': '8:00 AM – 9:00 AM'},
            {'Boys Lunch': '1:00 PM – 2:00 PM'},
            {'Boys Dinner': '8:00 PM – 9:00 PM'},
            {'Girls Breakfast': '7:30 AM – 9:00 AM'},
            {'Girls Lunch': '12:45 PM – 1:45 PM'},
            {'Girls Dinner': '7:30 PM – 9:00 PM'},
          ],
          bulletPoints: [
            'Student Mess Committee is formed every semester to decide weekly breakfast, lunch, and dinner menus.',
            'Hygienic vegetarian meals serving North and South Indian dishes.',
          ],
        ),
        DetailSection(
          sectionTitle: 'Gate Hours & Wellness',
          icon: Icons.shield_outlined,
          keyValues: [
            {'Boys Gate Closing': '10:00 PM to 6:00 AM'},
            {'Girls Gate Closing': '7:30 PM to 6:00 AM'},
          ],
          bulletPoints: [
            'Morning Yoga & Meditation classes conducted on alternate days for health & wellness.',
            '24/7 CCTV surveillance, biometric attendance, and security guard coverage.',
            'Guest rooms available for visiting parents/guardians on a nominal payment basis.',
          ],
        ),
      ],
      staffDirectory: [
        StaffMember(
          name: 'Dr. D Maheshkumar',
          designation: 'Boys Hostel Warden',
          department: 'Dean Student Welfare & Professor, ECE',
          phone: '+91-9448229773',
          email: 'maheshkumard@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Abhishek R',
          designation: 'Assistant Warden',
          department: 'Assistant Professor, Civil Engg.',
          phone: '+91-9535643887',
          email: 'abhishekr@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mr. Chandan N',
          designation: 'Hostel Incharge',
          department: 'Instructor, EIE Dept.',
          phone: '+91-8970123121',
          email: 'chandan@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Mrs. Rashmi S M',
          designation: 'Girls Hostel Warden',
          department: 'Assistant Professor, Civil Dept.',
          phone: '+91-9900363655',
          email: 'rashmism@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Smt. Jayashree M S',
          designation: 'Resident Manager',
          department: 'Girls Hostel, JSSATEB',
          phone: '+91-9448004544',
          email: 'jayashree@jssateb.ac.in',
        ),
      ],
      digitalLinks: [
        ResourceLink(
          title: 'Boys Hostel Facilities Details (PDF)',
          url: 'https://jssateb.ac.in/assets/Boys-Hostel Details_Website.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Boys Hostel Policy 2025 (PDF)',
          url: 'https://jssateb.ac.in/assets/boys hostel 2025.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Girls Hostel Policy 2025 (PDF)',
          url: 'https://jssateb.ac.in/assets/Girls Hostel Policy.docx  2025.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Hostel Mess Food Quotation Notice (PDF)',
          url: 'https://jssateb.ac.in/assets/Hostel_Food_Quotation_Website.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Hostel Mess Menu Details (PDF)',
          url: 'https://jssateb.ac.in/assets/Menu-Details.pdf',
          type: 'pdf',
        ),
      ],
      rulesAndTimings: [
        'Strict gate closure timings: Boys (10:00 PM), Girls (7:30 PM).',
        'Consumption of alcohol, smoking, or substance abuse is strictly prohibited and leads to immediate expulsion.',
        'Visitors and parents are allowed only in designated reception areas.',
        'Ragging is strictly banned as per Supreme Court & VTU regulations.',
      ],
    ),

    // 3. SPORTS & ATHLETICS COMPLEX
    DetailedFacilityItem(
      id: 'sports',
      title: 'Sports & Athletic Complex',
      category: 'Sports',
      subtitle: 'KSCA Turf Cricket Ground • 400m Track • Multi-Gym • Outdoor Courts',
      icon: Icons.sports_soccer_outlined,
      location: 'Main Sports Grounds & Indoor Sports Complex',
      overview:
          'Established in 1997, the Department of Physical Education promotes physical fitness, sportsmanship, and leadership. The college features a Karnataka State Cricket Association (KSCA) recognized Turf Cricket Ground—regarded as one of the best in Karnataka.',
      quickStats: {
        'Cricket Ground': 'KSCA Recognized Turf',
        'Athletics Track': '400-Meter Standard',
        'Outdoor Courts': 'Basketball, Volleyball, Football',
        'Indoor Arena': 'Table Tennis, Badminton, Chess',
        'Gymnasium': 'Multi-Gym Complex',
        'Tournaments': 'VTU Inter-Collegiate & KSCA',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Sports Grounds & Infrastructure',
          icon: Icons.sports_cricket_outlined,
          bulletPoints: [
            'KSCA Recognized Turf Cricket Ground: Hosts official Karnataka State Cricket Association division matches, women’s matches, and Under-14/16/19 zonal matches.',
            '400m Athletics Track & Football Ground for intra-college and inter-university meets.',
            'Outdoor Courts: Dedicated basketball, volleyball, and throwball courts with floodlighting.',
            'Indoor Sports Arena: Table Tennis, Badminton, Chess, and Carrom rooms.',
            'Multi-Gymnasium: Equipped with weight training equipment and fitness machinery.',
          ],
        ),
        DetailSection(
          sectionTitle: 'Tournaments & Host Events',
          icon: Icons.emoji_events_outlined,
          bulletPoints: [
            'Regular venue for VTU Inter-Collegiate Tournaments, Bengaluru South Zone Cricket Tournaments, and Single-Zone Athletics.',
            'Annual College Sports Meet organized for students and staff with track and field events.',
          ],
        ),
      ],
      staffDirectory: [
        StaffMember(
          name: 'Department of Physical Education',
          designation: 'Physical Education Director & Staff',
          department: 'Sports Complex, JSSATEB',
          phone: '+91-80-2861-0129',
          email: 'sports@jssateb.ac.in',
        ),
      ],
      digitalLinks: [
        ResourceLink(
          title: 'About Physical Education Department (PDF)',
          url: 'https://jssateb.ac.in/assets/About-Physical-Education-Dept..pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Sports Infrastructure & Facilities Details (PDF)',
          url: 'https://jssateb.ac.in/assets/Infrastructure-&-Facilities.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Sports Events Organised Report (PDF)',
          url: 'https://jssateb.ac.in/assets/Sports events Organised _2021-2022.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'University Players & Achievers Roster (PDF)',
          url: 'https://jssateb.ac.in/assets/University Players.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Students Achievements in VTU Tournaments (PDF)',
          url: 'https://jssateb.ac.in/assets/Students-Achivements.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Cricket Ground Sharing & Details (PDF)',
          url: 'https://jssateb.ac.in/assets/Ground-Sharing.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'PE Department Staff Directory (PDF)',
          url: 'https://jssateb.ac.in/assets/Staffs-of-PE-Dept..pdf',
          type: 'pdf',
        ),
      ],
      rulesAndTimings: [
        'Sports equipment is issued against college ID cards.',
        'Proper sports attire and non-marking shoes mandatory for indoor badminton and gym.',
        'Grounds available from 6:00 AM to 8:00 AM and 4:00 PM to 7:00 PM for general practice.',
      ],
    ),

    // 4. CAFETERIA & FOOD COURT
    DetailedFacilityItem(
      id: 'cafeteria',
      title: 'Campus Cafeteria & Food Court',
      category: 'Cafeteria',
      subtitle: '1000 sq. ft. Area • 500+ Seating Capacity • Steam Kitchen • Pure Veg',
      icon: Icons.local_cafe_outlined,
      location: 'Student Amenities Block & Cricket Ground Kiosk',
      overview:
          'Spanning 1,000 square feet, the campus canteen caters to over 500+ students and staff simultaneously. Equipped with a modern steam-cooking kitchen, it serves fresh, hygienic vegetarian South and North Indian meals.',
      quickStats: {
        'Canteen Area': '1,000 sq. ft.',
        'Seating Capacity': '500+ Seats',
        'Kitchen': 'Modern Steam Equipment',
        'Cuisine': 'Pure Veg North & South',
        'Kiosks': 'Café Corner & Hostel Outlets',
        'Quality Oversight': 'Canteen Committee Inspected',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Menu & Food Outlets',
          icon: Icons.fastfood_outlined,
          bulletPoints: [
            'Breakfast Menu: Masala Dosa, Set Dosa, Idly-Sambar, Rice Baths, Poori-Sabji.',
            'Lunch & Dinner: North Indian thalis, South Indian meals, Chapati, Curries, and snacks.',
            'Beverages: Seasonal fresh fruit juices, hot coffee, tea, and milkshakes.',
            'Café Corner: Located near the cricket ground for quick snacks and beverages.',
            'Hostel Canteens: Dedicated canteen services inside Boys and Girls hostels.',
          ],
        ),
        DetailSection(
          sectionTitle: 'Hygiene & Canteen Committee',
          icon: Icons.verified_user_outlined,
          bulletPoints: [
            'Regular inspections conducted by designated Canteen Governance Committee.',
            'Steam-cooked preparation ensuring health, cleanliness, and food safety standards.',
          ],
        ),
      ],
      staffDirectory: [
        StaffMember(
          name: 'Dr. P Mallu',
          designation: 'Chairperson, Canteen Committee',
          department: 'Department of Chemistry',
          phone: '+91-9480057349',
          email: 'mallup@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Dr. B P Shivakumar',
          designation: 'Member Convener',
          department: 'Department of Mechanical Engg.',
          phone: '+91-9731387331',
          email: 'bpshivakumar@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Dr. Swamy D R',
          designation: 'Committee Member',
          department: 'Department of Industrial Engg.',
          phone: '+91-9900005009',
          email: 'swamydr@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Dr. Nagabhushan',
          designation: 'Committee Member',
          department: 'Department of CSE',
          phone: '+91-9449711572',
          email: 'nagabhushan@jssateb.ac.in',
        ),
        StaffMember(
          name: 'Dr. D Jayadevappa',
          designation: 'Committee Member',
          department: 'Department of EIE',
          phone: '+91-9986134424',
          email: 'jayadevappa@jssateb.ac.in',
        ),
      ],
      digitalLinks: [],
      rulesAndTimings: [
        'Working Hours: 8:00 AM to 6:00 PM on all academic working days.',
        'Self-service counter system. Waste must be disposed of in designated bins.',
      ],
    ),

    // 5. INFRASTRUCTURE & DEPARTMENT LABS
    DetailedFacilityItem(
      id: 'labs',
      title: 'Infrastructure & Department Labs',
      category: 'Labs',
      subtitle: '21+ Acres • 3 Academic Blocks • 60+ Advanced Labs • AICTE & VTU Approved',
      icon: Icons.science_outlined,
      location: 'Academic Blocks 1, 2 & 3',
      overview:
          'Situated on a 21+ acre green campus on Dr. Vishnuvardhan Road, Uttarahalli-Kengeri Main Road, JSSATEB houses 3 main multi-storeyed academic blocks with 60+ specialized engineering & science research laboratories.',
      quickStats: {
        'Campus Area': '21+ Acres',
        'Academic Blocks': '3 Major Blocks',
        'Specialized Labs': '60+ Laboratories',
        'Classrooms': 'ICT Smart Classrooms',
        'Network': '300 Mbps Wi-Fi',
        'ERP System': 'College ERP Automation',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Academic Infrastructure & ERP',
          icon: Icons.business_outlined,
          bulletPoints: [
            '3 Multi-Storeyed Academic Blocks housing CSE, ISE, ECE, AI&ML, ME, CV, EEE, MBA, MCA, Physics, Chemistry, and Math departments.',
            'ICT Smart Classrooms equipped with interactive projectors, audio systems, and high-speed Wi-Fi.',
            'College Automation System (ERP Login) integrating student attendance, CIE marks, and timetable.',
            'Centralized campus Wi-Fi leased line with high-speed internet connectivity.',
          ],
        ),
        DetailSection(
          sectionTitle: 'Department Laboratories Covered',
          icon: Icons.biotech_outlined,
          bulletPoints: [
            'CSE & ISE: AI/ML Lab, Cloud Computing Lab, Data Structures Lab, Web Tech & Database Systems Lab.',
            'ECE & EIE: VLSI Design Lab, DSP & Embedded Systems Lab, IoT & Communication Lab, Microcontroller Lab.',
            'Civil Engg: Concrete & Highway Materials Lab, Environmental Engg Lab, Geotechnical & Surveying Lab.',
            'Mechanical Engg: Computer Aided Design (CAD/CAM) Lab, Heat Transfer & Energy Conversion Lab, Workshop.',
            'Basic Sciences: Engineering Physics Lab, Engineering Chemistry Lab, Language Communication Lab.',
          ],
        ),
      ],
      staffDirectory: [],
      digitalLinks: [
        ResourceLink(
          title: 'Institutional Organizational Chart (PDF)',
          url: 'https://jssateb.ac.in/assets/Organizational-chart.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'JSSATEB Service Rules Document (PDF)',
          url: 'https://jssateb.ac.in/assets/JSS-Service-Rules.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Statutory Committees Document (PDF)',
          url: 'https://jssateb.ac.in/assets/JSSATEB_ Website_Committees_Statuatory 26-27_28.09.2026.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Administration Committees Document (PDF)',
          url: 'https://jssateb.ac.in/assets/JSSATEB_ Website_Committees_Admin_ 26-27_ 28-09-2026.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'AICTE Extension of Approval 2025-26 (PDF)',
          url: 'https://jssateb.ac.in/assets/AICTE EOA for AY 2025-26 signed.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'AICTE Extension of Approval 2024-25 (PDF)',
          url: 'https://jssateb.ac.in/assets/AICTE-EOA-2025.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'AICTE Extension of Approval 2023-24 (PDF)',
          url: 'https://jssateb.ac.in/assets/AICTE-EOA-2024-25.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'VTU University Affiliation 2025-26 (PDF)',
          url: 'https://jssateb.ac.in/assets/VTU-EOA-2025-26-with-digital-sign.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'VTU University Affiliation 2024-25 (PDF)',
          url: 'https://jssateb.ac.in/assets/VTU-Affiliation-2024-25.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'VTU University Affiliation 2023-24 (PDF)',
          url: 'https://jssateb.ac.in/assets/VTU-Affiliation-letter-Ay-2023-24.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Financial Audit Report 2025-26 (PDF)',
          url: 'https://jssateb.ac.in/assets/Audit Report 2025-26.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Financial Audit Report 2024-25 (PDF)',
          url: 'https://jssateb.ac.in/assets/Audit Report 2024-25.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Financial Audit Report 2023-24 (PDF)',
          url: 'https://jssateb.ac.in/assets/Audit Report-2023-24.pdf',
          type: 'pdf',
        ),
        ResourceLink(
          title: 'Financial Audit Report 2022-23 (PDF)',
          url: 'https://jssateb.ac.in/assets/Audit-Report-2022-23.pdf',
          type: 'pdf',
        ),
      ],
      rulesAndTimings: [
        'Lab hours: 9:00 AM to 5:00 PM as per department schedule.',
        'Lab coats and safety gear mandatory for Chemistry, Workshop, and Heavy Machinery labs.',
      ],
    ),

    // 6. AUDITORIUMS & SEMINAR HALLS
    DetailedFacilityItem(
      id: 'infrastructure',
      title: 'Auditoriums & Seminar Halls',
      category: 'Infrastructure',
      subtitle: '4 Air-Conditioned Auditoriums • High-Def AV Systems • 1000+ Total Capacity',
      icon: Icons.domain_outlined,
      location: 'Central Academic Complex',
      overview:
          'JSSATEB features 4 state-of-the-art auditoriums and seminar halls equipped with modern acoustic engineering, high-definition projectors, motorized projection screens, and surround sound systems.',
      quickStats: {
        'Auditoriums': '4 AC Halls',
        'Total Capacity': '1000+ Attendees',
        'AV Projection': 'HD Projectors & Sound',
        'Events Hosted': 'Conferences, Fests, IEEE',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Technical Specifications & Usage',
          icon: Icons.event_seat_outlined,
          bulletPoints: [
            '4 fully air-conditioned auditoriums and seminar halls with modern acoustic design.',
            'High-definition multimedia projectors, motorized screens, and surround sound audio systems.',
            'Host venue for national IEEE conferences, VTU symposiums, guest lectures, placement pre-talks, and cultural fests.',
            'Flexible seating configurations accommodating up to 1000+ attendees collectively.',
          ],
        ),
      ],
      staffDirectory: [],
      digitalLinks: [],
      rulesAndTimings: [
        'Booking requires prior permission from Principal / Dean Academics.',
        'Food and beverages are strictly prohibited inside the auditoriums.',
      ],
    ),

    // 7. TRANSPORT SERVICES
    DetailedFacilityItem(
      id: 'transport',
      title: 'Transport Services',
      category: 'Transport',
      subtitle: 'Fleet of Buses • Major Bengaluru Routes • Metro Connectivity',
      icon: Icons.directions_bus_outlined,
      location: 'Campus Bus Depot & Kengeri Metro Station',
      overview:
          'JSSATEB operates a fleet of buses ensuring safe, comfortable, and punctual commuting for students and staff across key residential areas of Bengaluru city.',
      quickStats: {
        'Routes Covered': 'All Major City Areas',
        'Bus Fleet': 'GPS-Enabled Fleet',
        'Metro Connection': 'Near Kengeri Metro',
        'Parking': 'Student & Staff Parking',
      },
      sections: [
        DetailSection(
          sectionTitle: 'Bus Routes & Metro Connectivity',
          icon: Icons.map_outlined,
          bulletPoints: [
            'Buses service routes across Vijayanagar, Rajajinagar, Jayanagar, Banashankari, Electronic City, Yeshwanthpur, and Kengeri.',
            'Equipped with safety features, experienced drivers, and real-time route monitoring.',
            'Conveniently located near Kengeri Metro Station with frequent BMTC feeder bus services.',
            'Ample dedicated parking space for student two-wheelers and staff automobiles.',
          ],
        ),
      ],
      staffDirectory: [],
      digitalLinks: [],
      rulesAndTimings: [
        'Bus pass mandatory for commuting on college buses.',
        'Buses depart campus at 4:30 PM sharp after academic sessions.',
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'All';
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Library', 'Hostel', 'Labs', 'Sports', 'Cafeteria', 'Transport'];

    final filteredList = _selectedCategory == 'All'
        ? _facilities
        : _facilities
            .where((f) =>
                f.category.toLowerCase() == _selectedCategory.toLowerCase() ||
                (f.category == 'Infrastructure' && _selectedCategory == 'Labs'))
            .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: JSSColors.primaryMaroon),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Campus Facilities & Infrastructure',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JSSColors.primaryMaroon,
                fontSize: 16,
              ),
            ),
            Text(
              'JSSATE Bengaluru • Official Website Portal Data',
              style: TextStyle(
                fontSize: 11,
                color: JSSColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: JSSGeometricBackground(
        child: Column(
          children: [
            // Category Filter Bar
            Container(
              color: JSSColors.surfaceWhite.withValues(alpha: 0.9),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: categories.map((cat) {
                    final isSelected = _selectedCategory.toLowerCase() == cat.toLowerCase();
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text(cat),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : JSSColors.primaryMaroon,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        selectedColor: JSSColors.primaryMaroon,
                        backgroundColor: JSSColors.surfaceWhite,
                        side: BorderSide(
                          color: isSelected ? JSSColors.primaryMaroon : JSSColors.goldenAccent.withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = cat;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Facilities List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredList.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildCampusOverviewCard();
                  }
                  final item = filteredList[index - 1];
                  return _buildDetailedFacilityCard(item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampusOverviewCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                ),
                child: const Icon(Icons.apartment, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'JSSATEB Infrastructure Hub',
                      style: JSSTypography.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Official website records, PDF documents & portals',
                      style: TextStyle(
                        fontSize: 12,
                        color: JSSColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Comprehensive database containing 100% of official records extracted directly from jssateb.ac.in—including floor layouts, e-resource portals, staff directories, hostel mess timings, wardens, sports achievements, AICTE/VTU compliance reports, and direct PDF document access.',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: JSSColors.textDark,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _buildOverviewBadge(Icons.local_library, '48,727 Books'),
              _buildOverviewBadge(Icons.hotel, '768 Hostel Beds'),
              _buildOverviewBadge(Icons.sports_cricket, 'KSCA Turf Ground'),
              _buildOverviewBadge(Icons.restaurant, '1,000 sq.ft Canteen'),
              _buildOverviewBadge(Icons.picture_as_pdf, '35+ Official PDFs'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: JSSColors.goldenAccent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: JSSColors.primaryMaroon),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
              color: JSSColors.primaryMaroon,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedFacilityCard(DetailedFacilityItem item) {
    final isExpanded = _expandedFacilityIds.contains(item.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: JSSColors.primaryMaroon.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: JSSColors.primaryMaroon, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: JSSColors.primaryMaroon,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: JSSColors.goldenAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Overview Text
          Text(
            item.overview,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: JSSColors.textDark,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),

          // Quick Stats Grid
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: JSSColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: JSSColors.borderGrey),
            ),
            child: Wrap(
              spacing: 12,
              runSpacing: 10,
              children: item.quickStats.entries.map((e) {
                return SizedBox(
                  width: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.key,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: JSSColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        e.value,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: JSSColors.primaryMaroon,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Location Tag
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16, color: JSSColors.primaryMaroon),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.location,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: JSSColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Expandable Full Content Sections
          if (isExpanded) ...[
            Divider(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
            const SizedBox(height: 10),

            // Detailed Sections
            ...item.sections.map((sec) => _buildDetailSectionWidget(sec)),

            // Staff Directory
            if (item.staffDirectory.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Key Staff & Contact Directory',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 10),
              ...item.staffDirectory.map((staff) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: JSSColors.background,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                staff.name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: JSSColors.primaryMaroon,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              staff.designation,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: JSSColors.goldenAccent,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          staff.department,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: JSSColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            InkWell(
                              onTap: () => _launchURL(context, 'tel:${staff.phone}'),
                              child: Row(
                                children: [
                                  const Icon(Icons.phone, size: 13, color: JSSColors.primaryMaroon),
                                  const SizedBox(width: 4),
                                  Text(
                                    staff.phone,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.bold,
                                      color: JSSColors.primaryMaroon,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (staff.email.isNotEmpty) ...[
                              const SizedBox(width: 14),
                              Expanded(
                                child: InkWell(
                                  onTap: () => _launchURL(context, 'mailto:${staff.email}'),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.email, size: 13, color: JSSColors.primaryMaroon),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          staff.email,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: JSSColors.primaryMaroon,
                                            decoration: TextDecoration.underline,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  )),
            ],

            // Digital Resources & Portals & PDFs
            if (item.digitalLinks.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Digital Resources & Document Links (Tap to Open)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 10),
              ...item.digitalLinks.map((link) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => _launchURL(context, link.url),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: link.type == 'pdf'
                              ? const Color(0xFFFFF5F5)
                              : JSSColors.goldenAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: link.type == 'pdf'
                                ? JSSColors.primaryMaroon.withValues(alpha: 0.4)
                                : JSSColors.goldenAccent.withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: link.type == 'pdf'
                                    ? JSSColors.primaryMaroon.withValues(alpha: 0.1)
                                    : JSSColors.goldenAccent.withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                link.type == 'pdf'
                                    ? Icons.picture_as_pdf
                                    : link.type == 'tool'
                                        ? Icons.build_circle_outlined
                                        : Icons.open_in_new,
                                size: 18,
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
                                          link.title,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: JSSColors.primaryMaroon,
                                          ),
                                        ),
                                      ),
                                      if (link.type == 'pdf')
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
                                  const SizedBox(height: 2),
                                  Text(
                                    link.url,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      color: JSSColors.textMuted,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.open_in_new, size: 16, color: JSSColors.primaryMaroon),
                          ],
                        ),
                      ),
                    ),
                  )),
            ],

            // Rules & Timings
            if (item.rulesAndTimings.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Text(
                'Rules & Regulations',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
              const SizedBox(height: 8),
              ...item.rulesAndTimings.map((rule) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.gavel_outlined, size: 14, color: JSSColors.goldenAccent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            rule,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: JSSColors.textDark,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],

            const SizedBox(height: 10),
          ],

          // Toggle Expansion Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  if (isExpanded) {
                    _expandedFacilityIds.remove(item.id);
                  } else {
                    _expandedFacilityIds.add(item.id);
                  }
                });
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: JSSColors.primaryMaroon,
                side: const BorderSide(color: JSSColors.primaryMaroon, width: 1.2),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 20,
              ),
              label: Text(
                isExpanded ? 'Hide Detailed Record & Staff' : 'View Full Details, Staff & PDFs',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSectionWidget(DetailSection sec) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(sec.icon, size: 18, color: JSSColors.primaryMaroon),
              const SizedBox(width: 8),
              Text(
                sec.sectionTitle,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: JSSColors.primaryMaroon,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (sec.keyValues.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: JSSColors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: JSSColors.borderGrey),
              ),
              child: Column(
                children: sec.keyValues.map((kv) {
                  final entry = kv.entries.first;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: JSSColors.textMuted,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 6,
                          child: Text(
                            entry.value,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: JSSColors.primaryMaroon,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],

          if (sec.bulletPoints.isNotEmpty) ...[
            ...sec.bulletPoints.map((bp) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Icon(Icons.check_circle_outline, size: 14, color: JSSColors.goldenAccent),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          bp,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: JSSColors.textDark,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }
}
