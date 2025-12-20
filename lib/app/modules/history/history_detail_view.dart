import 'package:flutter/material.dart';

class HistoryDetailView extends StatelessWidget {
  final Map<String, dynamic> order;

  const HistoryDetailView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pesanan'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Alamat: ${order['address']}'),
            const SizedBox(height: 8),
            Text('Jarak: ${order['distance_km']} km'),
            Text('Ongkir: Rp ${order['shipping_cost']}'),
            const Divider(height: 24),
            Text(
              'Total Bayar: Rp ${order['total_price']}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('Status: ${order['status']}'),
          ],
        ),
      ),
    );
  }
}
