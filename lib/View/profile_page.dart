import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../View-Model/auth_viewmodel.dart';

class ProfileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authViewModel = Get.find<AuthViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff202A38),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          final user = authViewModel.currentUser.value;
          if (user == null) {
            return const Center(child: Text('No user data', style: TextStyle(color: Colors.white70)));
          }

          return Column(
            children: [
              const SizedBox(height: 50),

              // Profile Picture
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.deepPurple,
                child: Text(
                  user.username?.substring(0, 1).toUpperCase() ??
                      user.email?.substring(0, 1).toUpperCase() ?? 'U',
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),

              // User Info
              _buildInfoTile(Icons.person, 'Username', user.username ?? 'Not provided'),
              const SizedBox(height: 15),
              _buildInfoTile(Icons.email, 'Email', user.email ?? 'Not provided'),
              const SizedBox(height: 15),
              _buildInfoTile(Icons.phone, 'Mobile', user.mobile ?? 'Not provided'),

              const Spacer(),

              // Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: authViewModel.signOut,
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text('Logout', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff202A38),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}