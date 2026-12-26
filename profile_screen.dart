
import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile picture
            const CircleAvatar(
              radius: 55,
              backgroundColor: AppStyles.paleBlue,
              child: Icon(
                Icons.person,
                size: 65,
                color: AppStyles.primary,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Travel Explorer',
              style: AppStyles.heading,
            ),

            const Text(
              'traveller@example.com',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // Personal information
            profileOption(
              Icons.person_outline,
              'Personal Information',
            ),

            profileOption(
              Icons.confirmation_number_outlined,
              'My Bookings',
            ),

            profileOption(
              Icons.payment,
              'Payment Methods',
            ),

            profileOption(
              Icons.notifications_outlined,
              'Notifications',
            ),

            profileOption(
              Icons.settings_outlined,
              'Settings',
            ),

            profileOption(
              Icons.help_outline,
              'Help & Support',
            ),

            profileOption(
              Icons.logout,
              'Log Out',
            ),
          ],
        ),
      ),
    );
  }

  Widget profileOption(IconData icon, String title) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(
          icon,
          color: AppStyles.primary,
        ),
        title: Text(title),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: () {
          // Placeholder for future functionality
        },
      ),
    );
  }
}
