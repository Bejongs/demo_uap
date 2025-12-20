import 'package:get/get.dart';
import '../../data/datasources/supabase/order_remote_ds.dart';

class HistoryController extends GetxController {
  final orders = <Map<String, dynamic>>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;
      orders.value = await OrderRemoteDS().getOrders();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
