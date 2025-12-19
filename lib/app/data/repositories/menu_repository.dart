import '../datasources/supabase/menu_remote_ds.dart';
import '../models/dimsum_model.dart';

class MenuRepository {
  final MenuRemoteDS _ds = MenuRemoteDS();

  Future<List<DimsumModel>> getMenus() async {
    final data = await _ds.fetchMenus();
    return data.map((e) => DimsumModel.fromJson(e)).toList();
  }
}
