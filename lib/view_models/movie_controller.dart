import 'package:get/get.dart';
import 'package:flutter_mvvm/models/movie_model.dart';
import 'package:flutter_mvvm/data/repositories/movie_repository.dart';

// ── [L4 · VIEWMODEL] ─────────────────────────────────────────────
// Otak dari halaman pencarian. Menyimpan STATE (loading/error/data) dan
// menyiapkan data buat View. View tinggal "mendengarkan" tanpa mikir logic.
class MovieController extends GetxController {
  final MovieRepository _repository;

  MovieController({required MovieRepository repository}) : _repository = repository;

  // State reaktif: diberi .obs supaya UI (Obx) otomatis ikut berubah.
  var movieList = <Movie>[].obs;   // daftar film hasil pencarian
  var isLoading = false.obs;       // sedang ambil data?
  var errorMessage = ''.obs;       // pesan error (kosong = tidak ada error)

  void searchMovies(String query) async {
    if (query.isEmpty) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final movies = await _repository.fetchMovies(query);

      if (movies.isNotEmpty) {
        movieList.value = movies;
      } else {
        movieList.clear();
        errorMessage.value = 'Film tidak ditemukan';
      }
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
