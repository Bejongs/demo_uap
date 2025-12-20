import 'package:demo_uap/app/modules/home/home_binding.dart';
import 'package:demo_uap/app/modules/profile/profile_binding.dart';
import 'package:demo_uap/app/modules/profile/profile_view.dart';
import 'package:get/get.dart';
import '../modules/auth/login/login_view.dart';
import '../modules/auth/login/login_binding.dart';
import '../modules/auth/register/register_view.dart';
import '../modules/auth/register/register_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/home/detail/menu_detail_binding.dart';
import '../modules/home/detail/menu_detail_view.dart';
import '../modules/cart/cart_binding.dart';
import '../modules/cart/cart_view.dart';
import '../modules/checkout/checkout_binding.dart';
import '../modules/checkout/checkout_view.dart';
import '../modules/history/history_binding.dart';
import '../modules/history/history_view.dart';
import '../modules/main/main_binding.dart';
import '../modules/main/main_view.dart';
import'../core/middleware/auth_middleware.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: Routes.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),

    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: Routes.MENU_DETAIL,
      page: () => const MenuDetailView(),
      binding: MenuDetailBinding(),
    ),

    GetPage(
      name: Routes.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),

    GetPage(
      name: Routes.CHECKOUT,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),

    GetPage(
      name: Routes.HISTORY,
      page: () => const HistoryView(),
      binding: HistoryBinding(),
    ),

    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileView(), // Ganti dengan ProfileView() nanti
      binding: ProfileBinding(), // Ganti dengan ProfileBinding() nanti
    ),
  ];
}
