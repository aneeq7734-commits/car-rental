import 'package:flutter/material.dart';
import 'home_tab.dart'; // Humne home content ko alag kar diya
import 'rides_screen.dart';
import 'bookings_screen.dart';
import 'account_screen.dart';
import 'home_tab.dart';

class FleetScreen extends StatefulWidget {
  const FleetScreen({super.key});

  @override
  State<FleetScreen> createState() => _FleetScreenState();
}

class _FleetScreenState extends State<FleetScreen> {
  int _selectedIndex = 0;

  // Saari professional screens ki list
  final List<Widget> _screens = [
    const HomeTab(),       // Index 0
    const RidesScreen(),    // Index 1
    const BookingsScreen(), // Index 2
    const AccountScreen(),  // Index 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: _screens[_selectedIndex],
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        backgroundColor: const Color(0xFF1A1A1A),
        selectedItemColor: const Color(0xFF00E5FF),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.directions_car_filled), label: "Rides"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_turned_in), label: "Bookings"),
          BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: "Account"),
        ],
      ),
    );
  }
}