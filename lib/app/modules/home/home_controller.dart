import 'package:demo_uap/app/core/services/notification_service.dart';
import 'package:get/get.dart';
import '../../data/models/dimsum_model.dart';
import '../../data/repositories/menu_repository.dart';

class HomeController extends GetxController {
  final MenuRepository _repo = MenuRepository();

  var menus = <DimsumModel>[].obs;
  var isLoading = true.obs;
  final searchQuery = ''.obs;

  var selectedCategory = 'all'.obs;

  final categories = [
    'all',
    'dimsum',
    'snack',
    'best',
  ];

  @override
  void onInit() {
    super.onInit();
    loadMenus();
    NotificationService.instance.fetchTokenSafely();
  }

  Future<void> loadMenus() async {
    try {
      isLoading.value = true;
      menus.value = await _repo.getMenus();
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat menu');
    } finally {
      isLoading.value = false;
    }
  }

  List<DimsumModel> get filteredMenus {
    List<DimsumModel> result = menus;

    // filter category
    if (selectedCategory.value == 'best') {
      result = result.where((m) => m.isBest).toList();
    } else if (selectedCategory.value != 'all') {
      result = result
          .where((m) => m.category == selectedCategory.value)
          .toList();
    }

    // filter search
    if (searchQuery.value.isNotEmpty) {
      result = result.where((m) {
        return m.name
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase());
      }).toList();
    }

    return result;
  }

}
