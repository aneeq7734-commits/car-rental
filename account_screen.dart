import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Column(
        children: [
          const SizedBox(height: 60),
          const CircleAvatar(radius: 50, backgroundColor: Color(0xFF00E5FF), child: Icon(Icons.person, size: 50, color: Colors.black)),
          const SizedBox(height: 15),
          const Text("Shahzeb Khan", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text("Premium Member", style: TextStyle(color: Color(0xFF00E5FF))),
          const SizedBox(height: 30),
          _buildMenuTile(Icons.account_balance_wallet, "My Wallet", "PKR 15,400"),
          _buildMenuTile(Icons.history, "Ride History", "24 Completed"),
          _buildMenuTile(Icons.settings, "Settings", ""),
          const Spacer(),
          TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/login'), child: const Text("Logout", style: TextStyle(color: Colors.red))),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, String trailing) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title),
      trailing: Text(trailing, style: const TextStyle(color: Color(0xFF00E5FF))),
    );
  }
}