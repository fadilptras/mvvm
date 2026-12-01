import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_mvvm/routes/app_pages.dart';
import 'package:flutter_mvvm/routes/app_routes.dart';
import 'package:get/get.dart';

// [Sesi 4 · State & UI]
// Sekarang aplikasi memakai GetX: halaman dikelola lewat route + binding.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.home,
      getPages: AppPages.pages,
    );
  }
}
