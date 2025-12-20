import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';

import '../../modules/cart/cart_controller.dart';
import '../../data/repositories/maps_repository.dart';
import '../../data/datasources/supabase/order_remote_ds.dart';

class CheckoutController extends GetxController {
  final CartController cart = Get.find<CartController>();
  final MapsRepository _mapsRepo = MapsRepository();
  final mapController = MapController();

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
      await OrderRemoteDS().createOrder(
        totalPrice: cart.totalPrice,
        address: addressC.text.trim(),
        latitude: userLocation.value.latitude,
        longitude: userLocation.value.longitude,
        items: cart.cartItems,
      );


      cart.clearCart();

      Get.offAllNamed('/home');
      Get.snackbar('Berhasil', 'Pesanan berhasil dibuat');
    } catch (e) {
      Get.snackbar('Gagal', e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    addressC.dispose();
    super.onClose();
  }
}
