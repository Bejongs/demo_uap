import 'dimsum_model.dart';

class CartItemModel {
  final DimsumModel menu;
  int quantity;

  CartItemModel({
    required this.menu,
    this.quantity = 1,
  });

  int get totalPrice => menu.price * quantity;
}
