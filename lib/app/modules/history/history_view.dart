import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'history_controller.dart';
import 'history_detail_view.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
      return Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.orders.isEmpty) {
          return const Center(child: Text('Belum ada pesanan'));
        }

        return ListView.builder(
          itemCount: controller.orders.length,
          itemBuilder: (context, index) {
            final order = controller.orders[index];
            return ListTile(
              leading: const Icon(Icons.receipt_long),
              title: Text('Order #${order['id'].toString().substring(0, 8)}'),
              subtitle: Text(
                'Total: Rp ${order['total_price']}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Get.to(() => HistoryDetailView(order: order));
              },
            );
          },
        );
      });
  }
}
