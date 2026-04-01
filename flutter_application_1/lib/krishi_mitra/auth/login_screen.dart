import 'package:flutter/material.dart';
import 'package:flutter_application_1/krishi_mitra/consumer/feed.dart';
import 'package:flutter_application_1/krishi_mitra/farmer/dashboard.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Login Screen'),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ConsumerFeed()),
                );
              },
              child: const Text('Go to Consumer Feed'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const FarmerDashboard()),
                );
              },
              child: const Text('Go to Farmer Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}