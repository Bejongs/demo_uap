import 'package:get/get.dart';

import '../services/supabase_service.dart';
import '../services/auth_service.dart';
import '../../modules/cart/cart_controller.dart'; 

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SupabaseService>(SupabaseService(), permanent: true);
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<CartController>(CartController(), permanent: true,);
  }
}
