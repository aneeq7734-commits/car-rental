import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // SAFE DATA FETCHING: Agar data na mile toh crash nahi hoga
    final dynamic args = ModalRoute.of(context)?.settings.arguments;
    
    // Default data agar kuch miss ho jaye
    final String name = args is Map ? args['name'] ?? "Car Name" : "Car Name";
    final String img = args is Map ? args['img'] ?? "" : "";
    final String price = args is Map ? args['price'] ?? "0" : "0";

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image with Back Button
            Stack(
              children: [
                img.isNotEmpty 
                  ? Image.network(img, height: 350, width: double.infinity, fit: BoxFit.cover)
                  : Container(height: 350, color: Colors.grey[900], child: const Icon(Icons.image_not_supported)),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white), 
                      onPressed: () => Navigator.pop(context)
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                      Text("\$$price/day", style: const TextStyle(fontSize: 20, color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text("Premium Rental • Full Coverage • GPS Tracked", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 30),
                  
                  // Specs Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSpecItem(Icons.speed, "Top Speed", "325 km/h"),
                      _buildSpecItem(Icons.bolt, "Power", "602 hp"),
                      _buildSpecItem(Icons.event_seat, "Seats", "2 Adults"),
                    ],
                  ),
                  const SizedBox(height: 50),
                  
                  // Booking Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Booking request sent successfully!")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00E5FF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text("CONFIRM BOOKING", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF00E5FF)),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}