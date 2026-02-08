import 'package:deepflow_ai/views/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'home_view.dart';
import 'insights_view.dart';

// Importing the views we created earlier
// Note: In your local project, ensure home_view.dart and insights_view.dart are imported correctly.

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _currentIndex = 0;

  // List of screens for the navigation
  final List<Widget> _pages = [
    const HomeScreen(),     // Page 0: Social Feed
    const InsightsView(), // Page 1: AI Analytics
    const ProfileView(), // Page 2: User Settings
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010101),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 9.h,
      decoration: const BoxDecoration(
        color: Color(0xFF010101),
        border: Border(top: BorderSide(color: Color(0xFF111111), width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.grid_view_rounded, 0),
          _buildNavItem(Icons.analytics_outlined, 1),
          _buildNavItem(Icons.person_outline, 2),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF00D1FF) : Colors.white.withValues(alpha: 0.3),
            size: 28,
          ),
          if (isActive) ...[
            SizedBox(height: 4),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Color(0xFF00D1FF),
                shape: BoxShape.circle,
              ),
            )
          ]
        ],
      ),
    );
  }
}

