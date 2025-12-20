import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cart_controller.dart';
import '../../routes/app_routes.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang'),
        backgroundColor: Colors.red,
      ),
      bottomNavigationBar: Obx(
        () => controller.cartItems.isEmpty
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Get.toNamed(Routes.CHECKOUT);
                  },
                  child: Text(
                    'Checkout • Rp ${controller.totalPrice}',
                  ),
                ),
              ),
      ),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const Center(
            child: Text('Keranjang masih kosong'),
          );
        }

        return ListView.builder(
          itemCount: controller.cartItems.length,
          itemBuilder: (_, index) {
            final item = controller.cartItems[index];
            return ListTile(
              leading: Image.network(
                item.menu.imageUrl,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image),
              ),
              title: Text(item.menu.name),
              subtitle: Text('Rp ${item.menu.price}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => controller.decrement(index),
                    icon: const Icon(Icons.remove),
                  ),
                  Text(item.quantity.toString()),
                  IconButton(
                    onPressed: () => controller.increment(index),
                    icon: const Icon(Icons.add),
                  ),
                  IconButton(
                    onPressed: () => controller.remove(index),
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
