import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/cart_item_model.dart';

class OrderRemoteDS {
  final supabase = Supabase.instance.client;

  Future<String> createOrder({
  required int totalPrice,
  required String address,
  required double latitude,
  required double longitude,
  required List<CartItemModel> items,
}) async {
    final user = supabase.auth.currentUser;

    if (user == null) throw 'User belum login';

    final order = await supabase.from('orders').insert({
      'user_id': user.id,
      'total_price': totalPrice,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'status': 'pending',
    }).select().single();


    for (final item in items) {
      await supabase.from('order_items').insert({
        'order_id': order['id'],
        'menu_id': item.menu.id,
        'qty': item.quantity,
        'price': item.menu.price,
      });
    }

    return order['id'];
  }
}
