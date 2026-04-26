import 'package:flutter/material.dart';

class RidesScreen extends StatelessWidget {
  const RidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(title: const Text("Select Service"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // InDrive style Category Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildServiceIcon(Icons.bolt, "Luxury", true),
                _buildServiceIcon(Icons.family_restroom, "Family", false),
                _buildServiceIcon(Icons.business_center, "Business", false),
              ],
            ),
            const SizedBox(height: 30),
            // Map Placeholder (Pakistan Map feel)
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: NetworkImage("https://www.google.com/maps/d/u/0/thumbnail?mid=1yH7j0Y9S7o6v6_PZ1q8w4J-N8m8"), // Dummy map image
                  fit: BoxFit.cover,
                  opacity: 0.3
                ),
              ),
              child: const Center(child: Icon(Icons.location_on, color: Color(0xFF00E5FF), size: 50)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceIcon(IconData icon, String label, bool isActive) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: isActive ? const Color(0xFF00E5FF) : Colors.white10,
          child: Icon(icon, color: isActive ? Colors.black : Colors.white),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}