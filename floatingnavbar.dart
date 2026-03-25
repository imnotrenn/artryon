import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class FloatingBottomNavBar extends StatelessWidget {
  final Function(int) onTabChange;
  final int currentIndex;

  const FloatingBottomNavBar({
    super.key,
    required this.onTabChange,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: GNav(
          gap: 8,
          activeColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          duration: const Duration(milliseconds: 400),
          tabBackgroundColor: Colors.black,
          color: Colors.grey[600],
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Browse',
            ),
            GButton(
              icon: Icons.create, // or Icons.edit, Icons.brush
              text: 'Co-Create',
            ),
          ],
          selectedIndex: currentIndex,
          onTabChange: onTabChange,
        ),
      ),
    );
  }
}