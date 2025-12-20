import 'package:get/get.dart';

import '../home/home_controller.dart';
import '../history/history_controller.dart';
import '../profile/profile_controller.dart';
import 'main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController());

    // PERMANENT supaya tidak ke-dispose
    Get.put(HomeController(), permanent: true);
    Get.put(HistoryController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
  }
}
