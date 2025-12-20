import 'package:get/get.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/dimsum_model.dart';

class CartController extends GetxController {
  final cartItems = <CartItemModel>[].obs;

  void addToCart(DimsumModel menu, int qty) {
    final index =
        cartItems.indexWhere((e) => e.menu.id == menu.id);

    if (index >= 0) {
      cartItems[index].quantity += qty;
      cartItems.refresh();
    } else {
      cartItems.add(
        CartItemModel(menu: menu, quantity: qty),
      );
    }
  }

  void increment(int index) {
    cartItems[index].quantity++;
    cartItems.refresh();
  }

  void decrement(int index) {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      cartItems.refresh();
    }
  }

  void remove(int index) {
    cartItems.removeAt(index);
  }

  int get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalItem =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  void clearCart() {
    cartItems.clear();
  }
}
