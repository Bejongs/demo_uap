import 'package:get/get.dart';

class MainController extends GetxController {
  /// index tab aktif (0: Home, 1: History, 2: Profile)
  final currentIndex = 0.obs;

  /// ganti tab saat navbar ditekan
  void changeTab(int index) {
    currentIndex.value = index;
  }
}
