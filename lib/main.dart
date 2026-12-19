import 'package:flutter/material.dart';

import 'theme/jss_theme.dart';
import 'screens/home_screen.dart';
import 'screens/admissions_screen.dart';
import 'screens/updates_screen.dart';
import 'screens/academics_screen.dart';
import 'screens/about_contact_screen.dart';
import 'screens/external_links_screen.dart';
import 'screens/more_screen.dart';
import 'widgets/jss_drawer.dart';

void main() {
  runApp(const JSSConnectApp());
}

class JSSConnectApp extends StatelessWidget {
  const JSSConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JSS Academy of Technical Education, Bengaluru',
      theme: JSSTheme.lightTheme,
      home: const MainContainerScreen(),
    );
  }
}

class MainContainerScreen extends StatefulWidget {
  const MainContainerScreen({super.key});

  @override
  State<MainContainerScreen> createState() => _MainContainerScreenState();
}

class _MainContainerScreenState extends State<MainContainerScreen> {
  int selectedIndex = 0;

  late final List<Widget> _screens = [
    HomeScreen(onNavigateTab: _onItemTapped),
    const AdmissionsScreen(),
    const AcademicsScreen(),
    const UpdatesScreen(),
    const AboutContactScreen(),
    const ExternalLinksScreen(),
    const MoreScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: JSSDrawer(
        selectedIndex: selectedIndex,
        onSelectTab: _onItemTapped,
      ),
      // Only home page blends with top (appBar: null); other sections have a clean, visible AppBar with menu button
      appBar: selectedIndex == 0
          ? null
          : AppBar(
              backgroundColor: JSSColors.surfaceWhite,
              elevation: 1,
              titleSpacing: 16,
              title: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: JSSColors.surfaceWhite,
                      border: Border.all(
                        color: JSSColors.goldenAccent,
                        width: 1.5,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/images/logo.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error2, stackTrace2) =>
                            const Center(
                              child: Text(
                                'JSS',
                                style: TextStyle(
                                  color: JSSColors.primaryMaroon,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getScreenTitle(selectedIndex),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: JSSColors.primaryMaroon,
                            fontSize: 15,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Text(
                          'JSSATE Bengaluru',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: JSSColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Search feature'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.search,
                    color: JSSColors.primaryMaroon,
                  ),
                  tooltip: 'Search',
                ),
                IconButton(
                  onPressed: () => _onItemTapped(3), // Circular tab
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: JSSColors.primaryMaroon,
                  ),
                  tooltip: 'Notifications',
                ),
                const SizedBox(width: 4),
              ],
            ),
      body: _screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex < 5 ? selectedIndex : 4,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Admission',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Academics',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description),
            label: 'Circular',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About Us',
          ),
        ],
      ),
    );
  }

  String _getScreenTitle(int index) {
    switch (index) {
      case 1:
        return 'Admission';
      case 2:
        return 'Academics';
      case 3:
        return 'Circular';
      case 4:
        return 'About Us';
      case 5:
        return 'External Links';
      case 6:
        return 'More Sections';
      default:
        return 'JSS Connect';
    }
  }
}
