import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/cart_item_model.dart';

class OrderRemoteDS {
  final supabase = Supabase.instance.client;

  Future<String> createOrder({
    required int totalPrice,
    required String address,
    required double latitude,
    required double longitude,
    required double distanceKm,
    required int shippingCost,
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
      'distance_km': distanceKm,
      'shipping_cost': shippingCost,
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

  Future<List<Map<String, dynamic>>> getOrders() async {
    final user = supabase.auth.currentUser;
    if (user == null) throw 'User belum login';

    final data = await supabase
        .from('orders')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

}
