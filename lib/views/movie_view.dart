import 'package:flutter/material.dart';
import 'package:flutter_mvvm/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:flutter_mvvm/view_models/movie_controller.dart';
import 'package:flutter_mvvm/view_models/theme_controller.dart';

// ── [L4 · VIEW] ──────────────────────────────────────────────────
// Tampilan halaman pencarian. GetView<MovieController> = `controller`
// otomatis tersedia (didaftarkan lewat binding di app_pages.dart).
class MovieView extends GetView<MovieController> {
  final TextEditingController searchController = TextEditingController();

  final ThemeController themeController = Get.find();

  MovieView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie Database"),
        actions: [
          Obx(() => IconButton(
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => RotationTransition(turns: animation, child: child),
              child: Icon(
                themeController.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,
                key: ValueKey(themeController.isDarkMode.value),
              ),
            ),
            onPressed: themeController.toggleTheme,
          )),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Bagian Search Box (Tetap Sama)
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Cari Film...",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    controller.searchMovies(searchController.text);
                    FocusScope.of(context).unfocus();
                  },
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                filled: true,
                fillColor: Theme.of(context).cardColor,
              ),
              onSubmitted: (val) => controller.searchMovies(val),
            ),
            SizedBox(height: 16),

            // Bagian Result (Grid View)
            Expanded(
              // Obx = bagian yang otomatis di-update saat state berubah.
              child: Obx(() {
                // Urutan cek kondisi: loading -> error -> kosong -> data.
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (controller.errorMessage.isNotEmpty) {
                  return Center(child: Text(controller.errorMessage.value));
                }
                if (controller.movieList.isEmpty) {
                  return Center(child: Text("Data kosong, silakan cari film."));
                }

                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Jumlah kolom (2 kolom ke samping)
                    crossAxisSpacing: 12, // Jarak horizontal antar item
                    mainAxisSpacing: 12, // Jarak vertikal antar item
                    childAspectRatio: 0.65, // Rasio tinggi:lebar (makin kecil makin tinggi card-nya)
                  ),
                  itemCount: controller.movieList.length,
                  itemBuilder: (context, index) {
                    final movie = controller.movieList[index];
                    
                    // ANIMASI 1: TweenAnimationBuilder (Item muncul perlahan)
                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 400 + (index * 50)), // Staggered effect (muncul bergantian)
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return Transform.translate(
                          offset: Offset(0, 50 * (1 - value)), // Efek slide up
                          child: Opacity(
                            opacity: value, // Efek fade in
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
                        onTap: () => Get.toNamed(Routes.detail, arguments: movie.imdbID),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                  // ANIMASI 2: HERO (Gambar akan 'terbang' ke halaman detail)
                                  child: Hero(
                                    tag: movie.imdbID, // Tag harus unik per item
                                    child: Image.network(
                                      movie.poster,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) => Container(
                                        color: Colors.grey[300],
                                        child: Center(
                                          child: Icon(Icons.broken_image, color: Colors.grey),
                                        ),
                                      ),
                                      loadingBuilder: (ctx, child, progress) {
                                        if (progress == null) return child;
                                        return Center(child: CircularProgressIndicator());
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(movie.title, 
                                      maxLines: 2, 
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.titleSmall, // Pakai style tema
                                    ),
                                    Text(movie.year, style: Theme.of(context).textTheme.bodySmall),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
