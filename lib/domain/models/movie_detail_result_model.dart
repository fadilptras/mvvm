import 'package:flutter_mvvm/models/movie_detail_model.dart';
import 'package:flutter_mvvm/models/movie_model.dart';

// ── [L7 · DOMAIN MODEL] ──────────────────────────────────────────
// Menggabungkan 2 hal sekaligus: detail film + daftar rekomendasinya.
// Dibuat oleh Usecase supaya ViewModel cukup terima satu "paket" rapi.
class MovieDetailResult {
  final MovieDetail movieDetail;
  final List<Movie> movieRecommendations;

  MovieDetailResult({
    required this.movieDetail,
    required this.movieRecommendations,
  });
}
