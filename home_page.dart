import 'package:flutter/material.dart';
import 'package:artryon_thesis/components/floatingnavbar.dart';
import 'package:artryon_thesis/pages/catalogue_page.dart';
import 'package:artryon_thesis/pages/custom_creator_selection_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    const CataloguePage(),
    const CustomCreatorSelectionPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],
      bottomNavigationBar: FloatingBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
        currentIndex: _selectedIndex,
      ),
    );
  }
}