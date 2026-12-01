import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_mvvm/core/theme/app_theme.dart';
import 'package:flutter_mvvm/routes/app_pages.dart';
import 'package:flutter_mvvm/routes/app_routes.dart';
import 'package:flutter_mvvm/view_models/theme_controller.dart';
import 'package:get/get.dart';

// ── [L1 · ENTRY POINT] ───────────────────────────────────────────────
// Pintu masuk aplikasi. Semua eksekusi mulai dari fungsi main() ini.
void main() async {
  // Wajib dipanggil dulu sebelum pakai plugin / proses async sebelum runApp.
  WidgetsFlutterBinding.ensureInitialized();
  // ── [L2 · CONFIG] ──────────────────────────────────────────────
  // Baca file .env (berisi API_KEY). Karena dibaca sekali saat start,
  // kalau .env diubah kita harus RESTART app, bukan sekadar hot reload.
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // ── [L6 · ROOT APP] ──────────────────────────────────────────────
    // GetMaterialApp = versi GetX dari MaterialApp. Di sini kita pasang
    // tema, halaman awal, dan daftar route aplikasi.
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // Controller global didaftarkan di sini supaya bisa dipakai semua halaman.
      initialBinding: BindingsBuilder(() {
        Get.put(ThemeController());
      }),

      theme: AppTheme.light,    // tema terang
      darkTheme: AppTheme.dark, // tema gelap (dipakai saat dark mode aktif)

      initialRoute: Routes.home, // halaman pertama yang dibuka
      getPages: AppPages.pages,  // daftar route + binding tiap halaman
    );
  }
}
