import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_application_1/krishi_mitra/widgets/sensor_tile.dart';

class FarmerDashboard extends StatelessWidget {
  const FarmerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final dbRef = FirebaseDatabase.instance.ref('farms/farm_001/latest');

    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Dashboard')),

      body: StreamBuilder<DatabaseEvent>(
        stream: dbRef.onValue,
        builder: (context, snapshot) {

          // 
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }

          // 📭 No data
          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: Text('No data available'));
          }

          // ✅ Convert Firebase data → Map
          final data = Map<String, dynamic>.from(
            snapshot.data!.snapshot.value as Map,
          );

          return Padding(
            padding: const EdgeInsets.all(12),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [

                // 🌡 Temperature
                SensorTile(
                  label: 'Temperature',
                  value: data["temp"].toString(),
                  unit: '°C',
                  color: Colors.red,
                ),

                // 💧 Humidity
                SensorTile(
                  label: 'Humidity',
                  value: data["humidity"].toString(),
                  unit: '%',
                  color: Colors.blue,
                ),

                // 🌱 Moisture
                SensorTile(
                  label: 'Moisture',
                  value: data["moisture"].toString(),
                  unit: '%',
                  color: Colors.green,
                ),

                // 🧂 Salinity
                SensorTile(
                  label: 'Salinity',
                  value: data["salinity"].toString(),
                  unit: 'ppm',
                  color: Colors.orange,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
