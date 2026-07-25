import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'goals_screen.dart';
import 'history_screen.dart';
import 'manage_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final _pages = const [
    DashboardScreen(),
    GoalsScreen(),
    ManageScreen(),
    HistoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 390;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      body: IndexedStack(
        index: _index,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
<<<<<<< Updated upstream
        height: isCompact ? 62 : 68,
=======
        height: 64,
>>>>>>> Stashed changes
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        indicatorColor: const Color(0xFF2F6B73).withValues(alpha: 0.12),
        destinations: const [
          NavigationDestination(
<<<<<<< Updated upstream
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Start',
=======
            icon: Icon(Icons.dashboard_outlined, size: 26),
            selectedIcon: Icon(Icons.dashboard, size: 26),
            label: 'Home',
            tooltip: 'Startseite',
>>>>>>> Stashed changes
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined, size: 26),
            selectedIcon: Icon(Icons.emoji_events, size: 26),
            label: 'Ziele',
            tooltip: 'Sparziele',
          ),
          NavigationDestination(
<<<<<<< Updated upstream
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Admin',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Log',
=======
            icon: Icon(Icons.tune_outlined, size: 26),
            selectedIcon: Icon(Icons.tune, size: 26),
            label: 'Verwalten',
            tooltip: 'Aufgaben & Regeln',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined, size: 26),
            selectedIcon: Icon(Icons.history, size: 26),
            label: 'Verlauf',
            tooltip: 'Aktivitäten',
>>>>>>> Stashed changes
          ),
        ],
      ),
    );
  }
}