import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthRepository _repo = AuthRepository();

  // TEXT CONTROLLERS
  final emailC = TextEditingController();
  final passwordC = TextEditingController();

  // STATE
  final isLoading = false.obs;
  final rememberMe = false.obs;
  final isPasswordHidden = true.obs;

  // STORAGE
  final box = GetStorage();
  static const String rememberKey = 'remember_email';

  @override
  void onInit() {
    super.onInit();

    // LOAD EMAIL JIKA PERNAH DISIMPAN
    final savedEmail = box.read(rememberKey);
    if (savedEmail != null) {
      emailC.text = savedEmail;
      rememberMe.value = true;
    }
  }

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void goToRegister() {
    Get.toNamed(Routes.REGISTER);
  }

  Future<void> login() async {
    if (emailC.text.isEmpty || passwordC.text.isEmpty) {
      Get.snackbar('Error', 'Email dan password wajib diisi');
      return;
    }

    try {
      isLoading.value = true;

      await _repo.login(
        email: emailC.text,
        password: passwordC.text,
      );

      // SIMPAN / HAPUS EMAIL
      if (rememberMe.value) {
        box.write(rememberKey, emailC.text);
      } else {
        box.remove(rememberKey);
      }

      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.snackbar('Login gagal', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailC.dispose();
    passwordC.dispose();
    super.onClose();
  }
}