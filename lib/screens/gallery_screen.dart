import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class GalleryItem {
  final String title;
  final String category;
  final String assetPath;
  final String description;

  const GalleryItem({
    required this.title,
    required this.category,
    required this.assetPath,
    required this.description,
  });
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _selectedCategory = 'All';

  final List<GalleryItem> _galleryItems = const [
    // Main JSS Campus Picture first
    GalleryItem(
      title: 'JSSATEB Main Campus Overview',
      category: 'Campus',
      assetPath: 'assets/images/JSSATE.jpeg',
      description: 'The sprawling, lush green campus of JSS Academy of Technical Education, Bengaluru.',
    ),

    // Newly added pictures right after JSS campus picture
    // Practical Rooms (pr1 - pr6)
    GalleryItem(
      title: 'Practical Room 1 - Core Engineering Lab',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr1.jpg',
      description: 'State-of-the-art practical laboratory equipped for hands-on technical experiments.',
    ),
    GalleryItem(
      title: 'Practical Room 2 - Advanced Hardware Setup',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr2.jpg',
      description: 'Fully equipped experimental workspace for practical student sessions.',
    ),
    GalleryItem(
      title: 'Practical Room 3 - Specialized Equipment',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr3.jpg',
      description: 'Precision engineering instruments and tools for practical skill training.',
    ),
    GalleryItem(
      title: 'Practical Room 4 - Research & Testing Lab',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr4.jpg',
      description: 'Dedicated practical room for testing prototypes and conducting departmental projects.',
    ),
    GalleryItem(
      title: 'Practical Room 5 - Interactive Workstation',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr5.jpg',
      description: 'Collaborative practical workspace supporting student innovation and design.',
    ),
    GalleryItem(
      title: 'Practical Room 6 - Advanced Instrumentation',
      category: 'Practical Rooms',
      assetPath: 'assets/images/pr6.jpg',
      description: 'Modern instrumentation lab for specialized core branch practical assignments.',
    ),

    // Library (library1 - library3)
    GalleryItem(
      title: 'Central Library - Main Reading Hall',
      category: 'Library',
      assetPath: 'assets/images/library1.jpg',
      description: 'Spacious, quiet central library reading hall with extensive academic collections.',
    ),
    GalleryItem(
      title: 'Central Library - Digital & Reference Section',
      category: 'Library',
      assetPath: 'assets/images/library2.jpg',
      description: 'Digital library terminals and reference book sections for research and self-study.',
    ),
    GalleryItem(
      title: 'Central Library - Book Stacks & Study Area',
      category: 'Library',
      assetPath: 'assets/images/library3.jpg',
      description: 'Comprehensive book stacks housing thousands of volumes on engineering and sciences.',
    ),

    // Auditorium (auditorium1 - auditorium3)
    GalleryItem(
      title: 'Main Auditorium - Stage & Seating',
      category: 'Auditorium',
      assetPath: 'assets/images/auditorium1.jpg',
      description: 'Grand air-conditioned auditorium equipped with professional AV lighting and acoustics.',
    ),
    GalleryItem(
      title: 'Main Auditorium - Event Gallery',
      category: 'Auditorium',
      assetPath: 'assets/images/auditorium2.jpg',
      description: 'Spacious seating gallery hosting college cultural fests, conferences, and seminars.',
    ),
    GalleryItem(
      title: 'Main Auditorium - Exterior & Foyer',
      category: 'Auditorium',
      assetPath: 'assets/images/auditorium3.jpg',
      description: 'Welcoming entrance foyer of the main auditorium facility.',
    ),

    // Girls Hostel (gh1, gh2, gh3, gh4, gh6, gh7)
    GalleryItem(
      title: 'Girls Hostel - Residential Building',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh1.jpg',
      description: 'Secure, modern residential facility providing comfortable accommodation for girl students.',
    ),
    GalleryItem(
      title: 'Girls Hostel - Common Recreation Room',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh2.jpg',
      description: 'Relaxing indoor lounge and recreation area for hostel residents.',
    ),
    GalleryItem(
      title: 'Girls Hostel - Dining & Mess Block',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh3.jpg',
      description: 'Clean, hygienic dining hall serving nutritious and wholesome meals.',
    ),
    GalleryItem(
      title: 'Girls Hostel - Study & Reading Lounge',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh4.jpg',
      description: 'Quiet study rooms designated for late-night academic preparation.',
    ),
    GalleryItem(
      title: 'Girls Hostel - Courtyard & Greenery',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh6.jpg',
      description: 'Well-maintained green courtyards surrounding the hostel block.',
    ),
    GalleryItem(
      title: 'Girls Hostel - Security & Entrance',
      category: 'Girls Hostel',
      assetPath: 'assets/images/gh7.jpg',
      description: '27/7 secure gated entrance ensuring a safe living environment.',
    ),

    // Sports (sports1 - sports8)
    GalleryItem(
      title: 'Sports - Cricket & Football Field',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports1.jpg',
      description: 'Expansive outdoor playground hosting inter-college cricket and football tournaments.',
    ),
    GalleryItem(
      title: 'Sports - Basketball Court',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports2.jpg',
      description: 'Standard outdoor basketball court with night lighting facilities.',
    ),
    GalleryItem(
      title: 'Sports - Volleyball & Throwball Court',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports3.jpg',
      description: 'Dedicated courts for volleyball and throwball matches.',
    ),
    GalleryItem(
      title: 'Sports - Athletics Track',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports4.jpg',
      description: 'Running track for annual athletic meets and track events.',
    ),
    GalleryItem(
      title: 'Sports - Indoor Games Arena',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports5.jpg',
      description: 'Indoor facility for table tennis, chess, carrom, and badminton.',
    ),
    GalleryItem(
      title: 'Sports - Gymnasium & Fitness Center',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports6.jpg',
      description: 'Well-equipped gym supporting student fitness and physical wellness.',
    ),
    GalleryItem(
      title: 'Sports - Tournament Action',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports7.jpg',
      description: 'Students competing in zonal and state-level collegiate sporting events.',
    ),
    GalleryItem(
      title: 'Sports - Trophy & Award Display',
      category: 'Sports & Athletics',
      assetPath: 'assets/images/sports8.jpg',
      description: 'Showcasing championship trophies and medals won by JSSATEB sports teams.',
    ),

    // Events & Fests (media_4 through media_17)
    GalleryItem(
      title: 'Annual Cultural Fest Stage',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_4.jpg',
      description: 'Vibrant student performances and dazzling stage shows.',
    ),
    GalleryItem(
      title: 'Technical Symposium Exhibition',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_5.jpg',
      description: 'Student project displays and working models showcased during technical fests.',
    ),
    GalleryItem(
      title: 'Coding Hackathon & Conclave',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_6.jpg',
      description: 'Intense 24-hour coding hackathons and software design challenges.',
    ),
    GalleryItem(
      title: 'Guest Lecture & Expert Panel',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_7.jpg',
      description: 'Renowned industry leaders interacting with students.',
    ),
    GalleryItem(
      title: 'Workshop & Hands-on Training',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_8.jpg',
      description: 'Practical training sessions organized by student chapters.',
    ),
    GalleryItem(
      title: 'Annual Convocation Ceremony',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_10.jpg',
      description: 'Graduating students receiving degrees in the presence of dignitaries.',
    ),
    GalleryItem(
      title: 'Alumni Meet & Networking',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_11.jpg',
      description: 'Alumni returning to campus to mentor current students.',
    ),
    GalleryItem(
      title: 'Placement Success Celebration',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_12.jpg',
      description: 'Celebrating high placement milestones and corporate offers.',
    ),
    GalleryItem(
      title: 'National Conference Session',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_13.jpg',
      description: 'Researchers presenting papers at national engineering conferences.',
    ),
    GalleryItem(
      title: 'Robotics & AI Exhibition',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_14.jpg',
      description: 'Autonomous robots and AI prototypes built by engineering students.',
    ),
    GalleryItem(
      title: 'Eco-Club Plantation Drive',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_15.jpg',
      description: 'Students and faculty participating in green campus sustainability initiatives.',
    ),
    GalleryItem(
      title: 'Blood Donation Camp',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_16.jpg',
      description: 'NSS and student welfare wing conducting annual social service camps.',
    ),
    GalleryItem(
      title: 'Inter-College Debate & Quiz',
      category: 'Events & Fests',
      assetPath: 'assets/images/media_17.jpg',
      description: 'Intellectual competitions fostering eloquence and general awareness.',
    ),
  ];

  void _openImageViewer(BuildContext context, GalleryItem item) {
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
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                color: JSSColors.primaryMaroon,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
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
              // Image
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: Image.asset(
                  item.assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(Icons.broken_image_rounded, size: 48, color: JSSColors.textMuted),
                    ),
                  ),
                ),
              ),
              // Details
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: JSSColors.goldenAccent.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.category,
                        style: const TextStyle(
                          color: JSSColors.primaryMaroon,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.description,
                      style: const TextStyle(
                        color: JSSColors.textDark,
                        fontSize: 13.5,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Practical Rooms', 'Library', 'Auditorium', 'Girls Hostel', 'Sports & Athletics', 'Events & Fests'];

    final filteredItems = _selectedCategory == 'All'
        ? _galleryItems
        : _galleryItems.where((item) => item.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'Campus Gallery',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'JSSATEB Photo Gallery',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: JSSColors.primaryMaroon,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Explore our campus facilities, practical rooms, library, auditorium, girls hostel, sports, and events.',
                    style: TextStyle(color: JSSColors.textMuted, fontSize: 12.5, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 16),
                  // Category Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: categories.map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return Container(
                          margin: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = cat;
                              });
                            },
                            selectedColor: JSSColors.primaryMaroon,
                            backgroundColor: Colors.white,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : JSSColors.primaryMaroon,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected ? JSSColors.primaryMaroon : JSSColors.goldenAccent,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Gallery Grid
            Expanded(
              child: filteredItems.isEmpty
                  ? const Center(
                      child: Text(
                        'No photos found in this category.',
                        style: TextStyle(color: JSSColors.textMuted, fontWeight: FontWeight.bold),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.82,
                      ),
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openImageViewer(context, item),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Image.asset(
                                          item.assetPath,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => Container(
                                            color: Colors.grey.shade200,
                                            child: const Icon(Icons.image_rounded, size: 36, color: JSSColors.textMuted),
                                          ),
                                        ),
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: JSSColors.primaryMaroon.withValues(alpha: 0.85),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              item.category,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 9,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title,
                                          style: const TextStyle(
                                            color: JSSColors.primaryMaroon,
                                            fontWeight: FontWeight.w900,
                                            fontSize: 13,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          item.description,
                                          style: const TextStyle(
                                            color: JSSColors.textMuted,
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
