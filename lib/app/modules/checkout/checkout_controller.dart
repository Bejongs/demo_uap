import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';

import '../../core/services/notification_service.dart';
import '../../modules/cart/cart_controller.dart';
import '../../data/repositories/maps_repository.dart';
import '../../data/datasources/supabase/order_remote_ds.dart';
import '../../core/constants/store_location.dart';
import '../../core/utils/distance_helper.dart';
import '../../routes/app_routes.dart';

class CheckoutController extends GetxController {
  final CartController cart = Get.find<CartController>();
  final MapsRepository _mapsRepo = MapsRepository();
  final mapController = MapController();
  final distanceKm = 0.0.obs;
  final shippingCost = 0.obs;
  String? orderId;

  // FORM
  final addressC = TextEditingController();

  // STATE
  final isSubmitting = false.obs;
  final isMapLoading = true.obs;
  final userLocation = const LatLng(0, 0).obs;

  @override
  void onInit() {
    super.onInit();
    loadLocation();
  }

  Future<void> loadLocation() async {
    try {
      isMapLoading.value = true;
      userLocation.value = await _mapsRepo.getUserLocation();
      calculateShipping();
    } catch (e) {
      Get.snackbar('Error Lokasi', e.toString());
    } finally {
      isMapLoading.value = false;
    }
  }

  Future<void> checkout() async {
    if (addressC.text.trim().isEmpty) {
      Get.snackbar('Error', 'Alamat wajib diisi');
      return;
    }

    if (cart.cartItems.isEmpty) {
      Get.snackbar('Error', 'Keranjang kosong');
      return;
    }

    isSubmitting.value = true;

    try {
      orderId = await OrderRemoteDS().createOrder(
        totalPrice: cart.totalPrice,
        address: addressC.text.trim(),
        latitude: userLocation.value.latitude,
        longitude: userLocation.value.longitude,
        distanceKm: distanceKm.value,
        shippingCost: shippingCost.value,
        items: cart.cartItems,
      );


      if (orderId != null) {
        await NotificationService.instance.showOrderSuccess(
          orderId: orderId!,
          totalPrice: cart.totalPrice,
        );
      }

      cart.clearCart();

      Get.offAllNamed(Routes.MAIN);
      Get.snackbar('Berhasil', 'Pesanan berhasil dibuat');
    } catch (e) {
      Get.snackbar('Gagal', e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  void calculateShipping() {
    final distance = DistanceHelper.calculateDistance(
      StoreLocation.latitude,
      StoreLocation.longitude,
      userLocation.value.latitude,
      userLocation.value.longitude,
    );

    distanceKm.value = distance;
    shippingCost.value =
        (distance * StoreLocation.pricePerKm).round();
  }

  int get grandTotal =>
    cart.totalPrice + shippingCost.value;

  @override
  void onClose() {
    addressC.dispose();
    super.onClose();
  }
}
