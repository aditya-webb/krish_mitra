import 'package:flutter/material.dart';

class PassportScreen extends StatelessWidget {
  final String listingId;
  final Map<String, dynamic> data;

  const PassportScreen({
    super.key,
    required this.listingId,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Digital Passport')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(data.toString()),
      ),
    );
  }
}