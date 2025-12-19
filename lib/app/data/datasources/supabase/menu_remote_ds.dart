import '../../../core/services/supabase_service.dart';
import 'package:get/get.dart';

class MenuRemoteDS {
  final _client = Get.find<SupabaseService>().client;

  Future<List<Map<String, dynamic>>> fetchMenus() async {
    final res = await _client
        .from('menus')
        .select()
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(res);
  }
}
