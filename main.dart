import 'package:flutter/material.dart';
import 'fleet_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/fleet_screen.dart';
import 'screens/details_screen.dart';
import 'screens/home_tab.dart'; // Iska import lazmi hai

void main() {
  runApp(const SwiftDrivePremium());
}

class SwiftDrivePremium extends StatelessWidget {
  const SwiftDrivePremium({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Swift Drive',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
      ),
      
      // Sabse pehle ye screen khulegi
      initialRoute: '/', 
      
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/fleet': (context) => const FleetScreen(),
        '/details': (context) => const DetailsScreen(),
      },
    );
  }
}