import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Available Now", style: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
            const Text("Select Your Ride", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            
            // Professional Car Cards
            _buildCarCard(
              context, 
              "Lamborghini Huracán", 
              "https://images.unsplash.com/photo-1544636331-e26879cd4d9b?q=80&w=1000", 
              "450"
            ),
            const SizedBox(height: 20),
            _buildCarCard(
              context, 
              "Ferrari F8", 
              "https://images.unsplash.com/photo-1592198084033-aade902d1aae?q=80&w=1000", 
              "500"
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarCard(BuildContext context, String name, String img, String price) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/details', arguments: {'name': name, 'img': img, 'price': price}),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(img, height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/details', arguments: {'name': name, 'img': img, 'price': price}),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00E5FF),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text("DETAILS", style: TextStyle(color: Colors.black)),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}