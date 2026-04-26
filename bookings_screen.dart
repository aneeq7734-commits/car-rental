import 'package:flutter/material.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0F0F),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text("MY BOOKINGS", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: Color(0xFF00E5FF),
            labelColor: Color(0xFF00E5FF),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Active"),
              Tab(text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Active Bookings
            _buildActiveList(),
            // Past History
            _buildHistoryList(),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildBookingCard("Lamborghini Huracán", "26 April, 2024", "Confirmed", true),
      ],
    );
  }

  Widget _buildHistoryList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildBookingCard("Ferrari F8", "12 March, 2024", "Completed", false),
        _buildBookingCard("Porsche 911", "01 Feb, 2024", "Completed", false),
      ],
    );
  }

  Widget _buildBookingCard(String car, String date, String status, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isActive ? const Color(0xFF00E5FF).withOpacity(0.3) : Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(car, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF00E5FF).withOpacity(0.1) : Colors.white10,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status, style: TextStyle(color: isActive ? const Color(0xFF00E5FF) : Colors.grey, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}