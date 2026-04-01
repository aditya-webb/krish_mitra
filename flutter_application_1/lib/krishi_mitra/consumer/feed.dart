import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'passport.dart';

class ConsumerFeed extends StatelessWidget {
  const ConsumerFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fresh Produce Near You')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
          .collection('listings')
          .snapshots(), // live-updates whenever a listing changes
        builder: (ctx, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (ctx, i) {
              final d = docs[i].data() as Map<String, dynamic>;
              final score = d['quality_score'] ?? '–';
              final scoreColor = score == 'Excellent' ? Colors.green
                                : score == 'Good' ? Colors.orange
                                : Colors.red;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  title: Text('${d["crop"]} — ${d["quantity_kg"]} kg',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('₹${d["price_per_kg"]}/kg · ${d["farmer_name"]}'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: scoreColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(score, style: TextStyle(color: scoreColor, fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                  onTap: () => Navigator.push(ctx, MaterialPageRoute(
                    builder: (_) => PassportScreen(listingId: docs[i].id, data: d))),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
