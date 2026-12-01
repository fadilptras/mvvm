import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_mvvm/view_models/movie_detail_controller.dart';
import 'package:flutter_mvvm/routes/app_routes.dart';

// ── [L5 · VIEW DETAIL] ───────────────────────────────────────────
// Tampilan halaman detail. GetView artinya `controller` (MovieDetailController)
// otomatis tersedia tanpa Get.put manual. Semua data diambil dari controller.
class MovieDetailView extends GetView<MovieDetailController> {
  MovieDetailView({super.key});

  final String argImdbID = Get.arguments ?? '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar transparan agar gambar terlihat penuh
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white, shadows: [Shadow(color: Colors.black, blurRadius: 10)]),
      ),
      // Obx = "dengarkan" perubahan state di controller, lalu update UI.
      body: Obx(() {
        // Kondisi 1: masih loading -> spinner.
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        // Kondisi 2: ada error -> tampilkan pesan.
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        // Kondisi 3: data siap -> ambil "paket" dari domain layer.
        // Aman pakai `!` karena loading sudah selesai di titik ini.
        final detail = controller.data.value!.movieDetail;
        final recommendations = controller.data.value!.movieRecommendations;

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER GAMBAR (HERO DESTINATION)
              Stack(
                children: [
                  SizedBox(
                    height: 400,
                    width: double.infinity,
                    // Menangkap Hero dari halaman sebelumnya
                    child: Hero(
                      tag: detail.imdbID.isNotEmpty ? detail.imdbID : argImdbID,
                      child: Image.network(
                        detail.poster,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(color: Colors.grey),
                        loadingBuilder: (ctx, child, progress) {
                          if (progress == null) return child;
                          return Center(child: CircularProgressIndicator());
                        },
                      ),
                    ),
                  ),
                  // Gradient agar teks putih terbaca
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Theme.of(context).scaffoldBackgroundColor],
                          stops: [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // KONTEN TEKS (Dengan Animasi Slide Up)
              Transform.translate(
                offset: Offset(0, -40), // Sedikit naik menumpuk gambar
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Judul
                      Text(detail.title, 
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                          SizedBox(width: 5),
                          Text(detail.year),
                          SizedBox(width: 20),
                          Icon(Icons.movie_creation, size: 16, color: Colors.grey),
                          SizedBox(width: 5),
                          Text(detail.genre),
                        ],
                      ),
                      SizedBox(height: 20),
                      Divider(),
                      SizedBox(height: 20),
                      
                      // Animasi Teks Plot (Muncul perlahan)
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.0, end: 1.0),
                        duration: Duration(milliseconds: 800),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, 20 * (1 - value)),
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Plot Summary", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                            SizedBox(height: 10),
                            Text(
                              detail.plot,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Divider(thickness: 2),

              // ── [L7 · REKOMENDASI] ─────────────────────────────────
              // Data ini bukan dari controller langsung, tapi hasil Usecase
              // (film serupa berdasarkan genre) yang dikemas di MovieDetailResult.
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text("Film Serupa (${detail.genre.split(',')[0]})", 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              
              Container(
                height: 200, // Tinggi area scroll horizontal
                margin: EdgeInsets.symmetric(vertical: 10),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal, // Scroll ke samping
                  itemCount: recommendations.length,
                  itemBuilder: (context, index) {
                    final movie = recommendations[index];
                    return GestureDetector(
                      onTap: () {
                        // Navigasi ke detail film rekomendasi tersebut
                        // Menggunakan preventDuplicates: false agar bisa buka detail di atas detail
                        Get.offNamed(Routes.detail, arguments: movie.imdbID, preventDuplicates: false);
                      },
                      child: Container(
                        width: 120,
                        margin: EdgeInsets.only(left: 16),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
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
                            SizedBox(height: 5),
                            Text(movie.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}
