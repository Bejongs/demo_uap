import 'package:get/get.dart';
import '../../../data/models/dimsum_model.dart';

class MenuDetailController extends GetxController {
  late final DimsumModel menu;
  final quantity = 1.obs;

  @override
  void onInit() {
    super.onInit();
    menu = Get.arguments as DimsumModel;
  }

  void increment() => quantity.value++;
  void decrement() {
    if (quantity.value > 1) quantity.value--;
  }

  int get totalPrice => menu.price * quantity.value;
}
