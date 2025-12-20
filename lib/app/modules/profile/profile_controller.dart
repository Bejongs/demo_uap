import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../routes/app_routes.dart';

class ProfileController extends GetxController {
  final supabase = Supabase.instance.client;

  String get email => supabase.auth.currentUser?.email ?? '-';

  Future<void> logout() async {
    await Supabase.instance.client.auth.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }
}
