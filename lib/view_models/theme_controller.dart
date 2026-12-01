import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ── [L6 · VIEWMODEL TEMA] ───────────────────────────────────────
// Menyimpan pilihan tema. Karena .obs, tombol & UI otomatis ikut berubah.
class ThemeController extends GetxController {
  var isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.toggle();

    // Beri tahu GetX untuk mengganti tema aplikasi secara global.
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}
