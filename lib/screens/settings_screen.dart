import 'dart:ui';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
          image: AssetImage('assets/images/Background.jpg'),
          fit: BoxFit.fitHeight,
        )),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 15.0,
            sigmaY: 15.0,
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 80.0, bottom: 80.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25.0),
              child: Center(
                child: Container(
                  height: screenHeight * 0.85,
                  width: screenWidth * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    border: Border.all(width: 2.0, color: Colors.white30),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Column(
                    children: [
                      // Settings Options
                      ListTile(
                        leading: const Icon(Icons.person, color: Colors.white),
                        title: const Text('Profile',
                            style: TextStyle(color: Colors.white)),
                        onTap: () {
                          // Navigate to Profile Screen
                          Navigator.pushNamed(context, '/profile');
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.notifications, color: Colors.white),
                        title: const Text('Notifications',
                            style: TextStyle(color: Colors.white)),
                        onTap: () {
                          // Add functionality for notifications
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.lock, color: Colors.white),
                        title: const Text('Privacy',
                            style: TextStyle(color: Colors.white)),
                        onTap: () {
                          // Add functionality for privacy settings
                        },
                      ),
                      ListTile(
                        leading: const Icon(Icons.help, color: Colors.white),
                        title: const Text('Help & Support',
                            style: TextStyle(color: Colors.white)),
                        onTap: () {
                          // Add functionality for help & support
                        },
                      ),
                      // Add more settings options here if needed
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
