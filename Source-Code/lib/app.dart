import 'package:flutter/material.dart';

import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/followup_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

class GuardiaApp extends StatefulWidget {
  const GuardiaApp({
    super.key,
    this.userName = 'there',
    this.userEmail = 'Offline mode',
    this.onLogout,
  });

  final String userName;
  final String userEmail;
  final VoidCallback? onLogout;

  @override
  State<GuardiaApp> createState() => _GuardiaAppState();
}

class _GuardiaAppState extends State<GuardiaApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        userName: widget.userName,
        onStartChecklist: () => setState(() => _selectedIndex = 2),
        onOpenFollowUp: () => setState(() => _selectedIndex = 3),
        onOpenGuide: () => setState(() => _selectedIndex = 1),
      ),
      const GuideScreen(),
      const ChecklistScreen(),
      const FollowUpScreen(),
      ProfileScreen(
        userName: widget.userName,
        userEmail: widget.userEmail,
        onLogout: widget.onLogout,
      ),
    ];

    return MaterialApp(
      title: 'GUARDIA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Learn',
            ),
            NavigationDestination(
              icon: Icon(Icons.fact_check_outlined),
              selectedIcon: Icon(Icons.fact_check_rounded),
              label: 'Assessment',
            ),
            NavigationDestination(
              icon: Icon(Icons.checklist_outlined),
              selectedIcon: Icon(Icons.checklist_rounded),
              label: 'Checklist',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
