import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'qr_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Light background
      appBar: AppBar(
        title: const Text('ResQra Dashboard'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            _dashboardCard(
              icon: Icons.person,
              title: 'Medical Profile',
              subtitle: 'View and update health details',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.qr_code,
              title: 'Emergency QR Code',
              subtitle: 'Show QR during emergencies',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const QRScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.phone_in_talk,
              title: 'Emergency Contacts',
              subtitle: 'Manage emergency contact numbers',
              onTap: () {
                _showSnack(context, 'Feature coming soon');
              },
            ),
            _dashboardCard(
              icon: Icons.history,
              title: 'Access History',
              subtitle: 'View emergency access logs',
              onTap: () {
                _showSnack(context, 'Feature coming soon');
              },
            ),
            _dashboardCard(
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'App preferences and security',
              onTap: () {
                _showSnack(context, 'Feature coming soon');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.redAccent.withOpacity(0.1),
                child: Icon(icon, color: Colors.redAccent),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
