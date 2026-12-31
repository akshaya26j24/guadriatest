import 'package:flutter/material.dart';

import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/followup_screen.dart';
import 'screens/guide_screen.dart';
import 'theme/app_theme.dart';

class GuardiaApp extends StatefulWidget {
  const GuardiaApp({super.key});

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
        onStartChecklist: () => setState(() => _selectedIndex = 1),
        onOpenFollowUp: () => setState(() => _selectedIndex = 2),
        onOpenGuide: () => setState(() => _selectedIndex = 3),
      ),
      const ChecklistScreen(),
      const FollowUpScreen(),
      const GuideScreen(),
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
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.checklist_outlined),
              selectedIcon: Icon(Icons.checklist),
              label: 'Checklist',
            ),
            NavigationDestination(
              icon: Icon(Icons.flag_outlined),
              selectedIcon: Icon(Icons.flag),
              label: 'Follow-Up',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Guide',
            ),
          ],
        ),
      ),
    );
  }
}
