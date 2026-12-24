import 'package:flutter/material.dart';
import 'theme/jss_theme.dart';
import 'screens/home_screen.dart';
import 'screens/admissions_screen.dart';
import 'screens/academics_screen.dart';
import 'screens/updates_screen.dart';
import 'screens/about_us_screen.dart';
import 'widgets/jss_drawer.dart';
import 'widgets/jss_contact_modal.dart';
import 'widgets/jss_search_helper.dart';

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
  final ScrollController _homeScrollController = ScrollController();
  final ScrollController _admissionsScrollController = ScrollController();
  final ScrollController _academicsScrollController = ScrollController();
  final ScrollController _updatesScrollController = ScrollController();
  final ScrollController _aboutUsScrollController = ScrollController();

  late final List<Widget> _screens = [
    HomeScreen(onNavigateTab: _onItemTapped, scrollController: _homeScrollController),
    AdmissionsScreen(scrollController: _admissionsScrollController),
    AcademicsScreen(scrollController: _academicsScrollController),
    UpdatesScreen(scrollController: _updatesScrollController),
    AboutUsScreen(scrollController: _aboutUsScrollController),
  ];

  void _onItemTapped(int index) {
    if (index == selectedIndex) {
      ScrollController? activeController;
      switch (index) {
        case 0:
          activeController = _homeScrollController;
          break;
        case 1:
          activeController = _admissionsScrollController;
          break;
        case 2:
          activeController = _academicsScrollController;
          break;
        case 3:
          activeController = _updatesScrollController;
          break;
        case 4:
          activeController = _aboutUsScrollController;
          break;
      }
      if (activeController != null && activeController.hasClients) {
        activeController.animateTo(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    } else {
      setState(() {
        selectedIndex = index;
      });
    }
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
                      border: Border.all(color: JSSColors.goldenAccent, width: 1.5),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/images/logo.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error2, stackTrace2) => const Center(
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
                  onPressed: () => showJssSearchDialog(context, _onItemTapped),
                  icon: const Icon(Icons.search, color: JSSColors.primaryMaroon),
                  tooltip: 'Search',
                ),
                IconButton(
                  onPressed: () => showJssContactModal(context),
                  icon: const Icon(Icons.phone_in_talk_rounded, color: JSSColors.primaryMaroon),
                  tooltip: 'Contact Us',
                ),
                const SizedBox(width: 4),
              ],
            ),
      body: _screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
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
            label: 'Admissions',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Academics',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Updates',
          ),
          NavigationDestination(
            icon: Icon(Icons.business_outlined),
            selectedIcon: Icon(Icons.business),
            label: 'About Us',
          ),
        ],
      ),
    );
  }

  String _getScreenTitle(int index) {
    switch (index) {
      case 1:
        return 'Admissions 2026-27';
      case 2:
        return 'Academics & Departments';
      case 3:
        return 'Circulars & Updates';
      case 4:
        return 'About Us';
      default:
        return 'JSS Connect';
    }
  }
}
