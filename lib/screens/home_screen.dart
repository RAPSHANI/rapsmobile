import 'package:flutter/material.dart';
import 'villa_list_screen.dart';
import 'partner_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    VillaListScreen(),
    PartnerScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Villa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Partner',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xFF1976D2),
        onTap: _onItemTapped,
      ),
    );
  }
}
