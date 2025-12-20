import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../../core/theme/theme_controller.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return SafeArea(
      child: Column(
          children: [
            const SizedBox(height: 32),

            /// ===== AVATAR =====
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                size: 48,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 12),

            /// EMAIL
            Text(
              controller.email,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 32),

            /// ===== CONTENT =====
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(
                  children: [
                    /// RIWAYAT
                    ListTile(
                      leading: const Icon(Icons.history),
                      title: const Text('Riwayat Pesanan'),
                      onTap: () =>
                          Get.toNamed(Routes.HISTORY),
                    ),

                    const Divider(),

                    /// DARK MODE
                    Obx(() => SwitchListTile(
                          title: const Text('Dark Mode'),
                          secondary:
                              const Icon(Icons.dark_mode),
                          value:
                              themeController.isDarkMode.value,
                          onChanged:
                              themeController.toggleTheme,
                        )),

                    const Divider(),

                    /// LOGOUT
                    ListTile(
                      leading: const Icon(Icons.logout),
                      title: const Text('Logout'),
                      onTap: controller.logout,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
      
  }
}
